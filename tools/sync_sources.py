#!/usr/bin/env python3
"""Sync vendored skill repos in this library from their upstream sources.

For each entry in sources.json: shallow-clones the upstream repo (at its
latest stable tag with --stable, else the default branch), mirrors the content
into the library path, updates the recorded commit, regenerates SOURCES.md and
rebuilds the index.

Usage:
  python3 tools/sync_sources.py                     # dry-run, all sources
  python3 tools/sync_sources.py --apply             # apply + reindex
  python3 tools/sync_sources.py --stable            # prefer latest semver tag
  python3 tools/sync_sources.py muse/community/muse-skills   # subset
"""
import argparse
import filecmp
import json
import re
import shutil
import subprocess
import sys
import tempfile
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = ROOT / "sources.json"


def run(cmd, cwd=None):
    return subprocess.run(
        cmd, cwd=cwd, check=True, capture_output=True, text=True
    ).stdout.strip()


def latest_tag(url: str):
    """Highest semver-looking tag, or None."""
    out = run(["git", "ls-remote", "--tags", "--refs", url])
    tags = [l.split("refs/tags/")[-1] for l in out.splitlines() if "refs/tags/" in l]

    def key(t):
        m = re.search(r"(\d+)\.(\d+)\.(\d+)", t)
        return tuple(map(int, m.groups())) if m else None

    versioned = [(key(t), t) for t in tags if key(t)]
    return max(versioned)[1] if versioned else None


def diff_mirror(src: Path, dst: Path):
    added, changed, removed = [], [], []
    src_files = set()
    for p in src.rglob("*"):
        if ".git" in p.parts or not p.is_file():
            continue
        rel = p.relative_to(src)
        src_files.add(rel)
        d = dst / rel
        if not d.exists():
            added.append(str(rel))
        elif not filecmp.cmp(p, d, shallow=False):
            changed.append(str(rel))
    for p in dst.rglob("*"):
        if p.is_file() and p.relative_to(dst) not in src_files:
            removed.append(str(p.relative_to(dst)))
    return added, changed, removed


def apply_mirror(src: Path, dst: Path):
    for p in src.rglob("*"):
        if ".git" in p.parts:
            continue
        rel = p.relative_to(src)
        d = dst / rel
        if p.is_dir():
            d.mkdir(parents=True, exist_ok=True)
        elif p.is_file():
            d.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(p, d)
    # remove files (and then empty dirs) that no longer exist upstream
    for p in sorted(dst.rglob("*"), key=lambda x: len(x.parts), reverse=True):
        rel = p.relative_to(dst)
        if p.is_file() and not (src / rel).exists():
            p.unlink()
        elif p.is_dir() and not (src / rel).exists():
            try:
                p.rmdir()
            except OSError:
                pass


def write_sources_md(sources):
    lines = [
        "# Sources",
        "",
        "Skills were cloned from these public repositories. Nested git histories "
        "were removed from the library; this records the upstream commit each copy "
        "came from. Refresh with `python3 tools/sync_sources.py --apply`.",
        "",
        "| Local path | Upstream | Commit |",
        "| --- | --- | --- |",
    ]
    for s in sorted(sources, key=lambda x: x["path"]):
        lines.append(f"| `{s['path']}` | {s['url']} | `{s['commit']}` |")
    lines.append("")
    (ROOT / "SOURCES.md").write_text("\n".join(lines), encoding="utf-8")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--apply", action="store_true", help="write changes (default: dry-run)")
    ap.add_argument("--stable", action="store_true", help="use latest semver tag when available")
    ap.add_argument("paths", nargs="*", help="subset of local paths to sync")
    args = ap.parse_args()

    sources = json.loads(MANIFEST.read_text())
    chosen = [
        s for s in sources
        if not args.paths or any(s["path"].startswith(p.rstrip("/")) for p in args.paths)
    ]
    if not chosen:
        sys.exit("no matching sources")

    for s in chosen:
        dst = ROOT / s["path"]
        with tempfile.TemporaryDirectory() as td:
            repo = Path(td) / "repo"
            tag = latest_tag(s["url"]) if args.stable else None
            if tag:
                run(["git", "clone", "-q", "--depth", "1", "--branch", tag, s["url"], str(repo)])
            else:
                run(["git", "clone", "-q", "--depth", "1", s["url"], str(repo)])
            commit = run(["git", "rev-parse", "HEAD"], cwd=repo)
            label = f"tag {tag}" if tag else run(
                ["git", "rev-parse", "--abbrev-ref", "HEAD"], cwd=repo
            )
            added, changed, removed = diff_mirror(repo, dst)
            state = "up-to-date" if commit == s["commit"] else f"{s['commit'][:10]} -> {commit[:10]}"
            print(f"\n{s['path']}  ({label}, {state})")
            for name, items in (("added", added), ("changed", changed), ("removed", removed)):
                if items:
                    print(f"  {name}: {len(items)}")
                    for f in items[:5]:
                        print(f"    {f}")
                    if len(items) > 5:
                        print(f"    ... and {len(items) - 5} more")
            if not (added or changed or removed):
                print("  no file changes")
            if args.apply:
                apply_mirror(repo, dst)
                s["commit"] = commit
                s["ref"] = tag or label
                s["synced_at"] = datetime.now(timezone.utc).isoformat(timespec="seconds")

    if args.apply:
        MANIFEST.write_text(json.dumps(sources, indent=2) + "\n", encoding="utf-8")
        write_sources_md(sources)
        run([sys.executable, str(ROOT / "tools" / "build_index.py")])
        print("\nApplied. sources.json / SOURCES.md / INDEX.md / skills.json updated.")
    else:
        print("\nDry-run only. Re-run with --apply to write changes.")


if __name__ == "__main__":
    main()
