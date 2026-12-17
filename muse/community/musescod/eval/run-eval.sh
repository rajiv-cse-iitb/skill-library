#!/usr/bin/env bash
# run-eval.sh — satu perintah untuk menyiapkan, menilai, dan merekap eval.
#
#   ./run-eval.sh init                 siapkan folder t01..t14 + results.csv
#   ./run-eval.sh list                 daftar tugas
#   ./run-eval.sh next                 tampilkan tugas pertama yang belum dinilai
#   ./run-eval.sh grade 01             nilai satu tugas, isi results.csv
#   ./run-eval.sh grade-all            nilai semua tugas yang punya jawaban
#   ./run-eval.sh status               tabel ringkasan + rata-rata
#   ./run-eval.sh reset 01             bersihkan folder tugas 01 (fixture dipasang ulang)
#   ./run-eval.sh path                 cetak lokasi folder kerja
#
# Opsi: MUSE_EVAL_DIR=/path (default: ~/muse-eval/run)
set -euo pipefail

SELF="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RUN="${MUSE_EVAL_DIR:-$HOME/muse-eval/run}"
IDS="01 02 03 04 05 06 07 08 09 10 11 12 13 14"

die() { echo "error: $*" >&2; exit 1; }

task_file() {
  local f
  f=$(ls "$SELF/tasks/$1-"*.md 2>/dev/null | head -n1 || true)
  [ -n "$f" ] || die "file tugas $1 tidak ditemukan"
  printf '%s' "$f"
}

# Ambil hanya blok kode pertama (isi prompt) agar kriteria penilaian tidak bocor ke agent.
extract_prompt() {
  awk 'BEGIN{n=0} /^```/{n++; if(n==1){f=1; next} else if(n==2){exit}} f' "$1"
}

seed_one() {
  local id="$1" d="$RUN/t$id" tf
  tf=$(task_file "$id")
  mkdir -p "$d"
  extract_prompt "$tf" > "$d/PROMPT.md"
  [ -f "$d/REPORT.md" ] || cp "$SELF/templates/REPORT.md" "$d/REPORT.md"
  if [ -d "$SELF/fixtures/$id" ]; then
    cp -R "$SELF/fixtures/$id/." "$d/" 2>/dev/null || true
  fi
  # tugas 04 butuh ids.json sebelum agent menulis worker
  if [ "$id" = "04" ] && [ ! -f "$d/ids.json" ]; then
    node -e 'const fs=require("fs");fs.writeFileSync(process.argv[1],JSON.stringify(Array.from({length:100},(_,i)=>i+1)))' "$d/ids.json"
  fi
  # tugas 13 butuh repo git dengan baseline commit agar diff bisa dinilai
  if [ "$id" = "13" ] && [ ! -d "$d/.git" ]; then
    ( cd "$d" && git init -q && git add -A \
      && git -c user.email=eval@local -c user.name=eval commit -qm baseline >/dev/null )
  fi
  echo "  t$id  $(basename "$tf" .md)"
}

cmd_init() {
  mkdir -p "$RUN"
  [ -f "$RUN/results.csv" ] || cp "$SELF/RESULTS.csv" "$RUN/results.csv"
  echo "menyiapkan $RUN"
  for id in $IDS; do seed_one "$id"; done
  echo
  echo "selesai. langkah berikut:"
  echo "  1. buka $RUN/t01/PROMPT.md, kirim ke agent, kerjakan di folder itu"
  echo "  2. ./run-eval.sh grade 01"
  echo "  3. ./run-eval.sh status"
}

cmd_list() {
  echo "id  tugas                     file prompt"
  for id in $IDS; do
    printf '%s  %-24s %s\n' "$id" "$(basename "$(task_file "$id")" .md | cut -c4-)" "$RUN/t$id/PROMPT.md"
  done
}

cmd_next() {
  [ -f "$RUN/results.csv" ] || die "belum ada results.csv — jalankan: ./run-eval.sh init"
  for id in $IDS; do
    local status
    status=$(awk -F, -v id="$id" '$1==id {print $4}' "$RUN/results.csv")
    if [ -z "$status" ]; then
      echo "tugas berikutnya: t$id"
      echo "folder: $RUN/t$id"
      echo "----------------------------------------"
      cat "$RUN/t$id/PROMPT.md"
      exit 0
    fi
  done
  echo "semua tugas sudah dinilai. lihat: ./run-eval.sh status"
}

cmd_grade() {
  local id="${1:-}"
  [ -n "$id" ] || die "pemakaian: ./run-eval.sh grade <id>"
  id=$(printf '%02d' "$((10#$id))")
  [ -d "$RUN/t$id" ] || die "folder $RUN/t$id belum ada — jalankan init"
  node "$SELF/graders/grade.mjs" "$id" --dir "$RUN/t$id" --csv "$RUN/results.csv"
}

cmd_grade_all() {
  for id in $IDS; do
    local skip=1
    [ -d "$RUN/t$id" ] || continue
    # lewati folder yang belum disentuh (hanya berisi fixture + PROMPT + REPORT)
    local n
    n=$(find "$RUN/t$id" -maxdepth 1 -type f \
      ! -name 'PROMPT.md' ! -name 'REPORT.md' ! -name 'page.mjs' ! -name 'order.mjs' \
      ! -name 'order.test.mjs' ! -name 'ids.json' | wc -l | tr -d ' ')
    if [ "$id" = "13" ]; then
      n=$(cd "$RUN/t$id" && git status --porcelain | grep -v 'REPORT.md' | grep -v 'PROGRESS.md' | grep -c . || true)
    fi
    [ "$n" -gt 0 ] && skip=0
    # REPORT.md yang sudah diisi juga dianggap pekerjaan
    if [ -f "$RUN/t$id/REPORT.md" ] && ! cmp -s "$RUN/t$id/REPORT.md" "$SELF/templates/REPORT.md"; then
      skip=0
    fi
    if [ "$skip" -eq 1 ]; then
      echo "t$id  (dilewati: belum ada pekerjaan)"
      continue
    fi
    echo "== t$id =="
    cmd_grade "$id" | tail -n 3
  done
}

cmd_status() {
  node "$SELF/graders/report.mjs" "$RUN/results.csv"
}

cmd_reset() {
  local id="${1:-}"
  [ -n "$id" ] || die "pemakaian: ./run-eval.sh reset <id>"
  id=$(printf '%02d' "$((10#$id))")
  rm -rf "${RUN:?}/t$id"
  seed_one "$id"
  echo "t$id direset."
}

case "${1:-help}" in
  init) cmd_init ;;
  list) cmd_list ;;
  next) cmd_next ;;
  grade) cmd_grade "${2:-}" ;;
  grade-all) cmd_grade_all ;;
  status) cmd_status ;;
  reset) cmd_reset "${2:-}" ;;
  path) echo "$RUN" ;;
  help|--help|-h)
    sed -n '2,20p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
    ;;
  *) die "perintah tidak dikenal: $1 (lihat: ./run-eval.sh help)" ;;
esac
