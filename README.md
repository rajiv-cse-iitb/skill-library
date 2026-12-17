# Skill Library

Local collection of **free** skills for the three terminal coding agents:
Codex (OpenAI), Claude Code (Anthropic) and Muse Code (Meta), plus community collections.

> Paid/marketplace skills are not included yet. When bought, they belong in a
> separate `paid/` tree so the two never mix.

## Layout

```
skill-library/
├── INDEX.md          # every skill: name, description, path (auto-generated)
├── skills.json       # same index as machine-readable JSON
├── SOURCES.md        # upstream repo + pinned commit per source (auto-generated)
├── sources.json      # machine-readable source manifest
├── tools/
│   ├── build_index.py   # rescan and regenerate INDEX.md + skills.json
│   ├── sync_sources.py  # pull upstream updates into the library, then reindex
│   └── install.sh       # symlink a skill into an agent's discovery dir
├── .github/workflows/skill-index.yml  # CI: rebuild on main, freshness check on PRs
├── codex/
│   └── official/openai-skills/          # github.com/openai/skills
├── claude/
│   └── official/anthropics-skills/      # github.com/anthropics/skills
├── muse/
│   ├── official/muse-code-sdk/          # github.com/meta-models/muse-code-sdk (SDK, no skills)
│   └── community/
│       ├── awesome-muse-code/          # curated list of Muse ecosystem projects
│       ├── oh-my-musecode/             # 154 skills, hooks, commands
│       ├── musescd/                    # Indonesian rules + 6 skills + evals
│       ├── muse-skills/                # delegation skills (muse exec)
│       └── congestion-control/         # parallel-agent congestion skill
└── shared/
    └── community/
        ├── skills-marketplace/         # Aviv Sinai's Claude/Codex plugin registry
        └── delegate-to-muse/           # Claude skill for handing work to Muse
```

`INDEX.md` is the catalog. Counts change as repos update, so trust the index,
not this README.

## Where each agent looks for skills

| Agent | Personal skills | Project skills |
| --- | --- | --- |
| Claude Code | `~/.claude/skills/<name>/SKILL.md` | `.claude/skills/` |
| Codex | `~/.agents/skills` (also `/etc/codex/skills`) | `.agents/skills/` in the repo |
| Muse Code | `~/.config/muse/skills` or `~/.agents/skills` | `.agents/skills/` in the repo |

Muse Code also reads `~/.claude/skills` and `$CODEX_HOME/skills` by default, so
`~/.agents/skills` is the one directory all three can share.

## Install a skill

```bash
# symlink (stays in sync with the library)
./tools/install.sh muse/community/muse-skills/skills/<skill> claude

# targets: claude | codex | muse   (codex and muse both land in ~/.agents/skills by default)
```

Or copy the skill folder into the agent's skills directory by hand.

## Refresh the library

Every source repo is tracked in `sources.json` (upstream URL + pinned commit).
`tools/sync_sources.py` re-clones each upstream – at its latest stable tag with
`--stable`, else the default branch – mirrors the changes in, updates the
manifest and rebuilds the index:

```bash
python3 tools/sync_sources.py                     # dry-run: show what changed upstream
python3 tools/sync_sources.py --stable --apply     # pull latest stable releases + reindex
python3 tools/sync_sources.py muse/community/oh-my-musecode --apply   # just one repo
```

## Compatibility notes

- Skills follow the Agent Skills open standard (`SKILL.md` + frontmatter), but
  Claude Code supports extra frontmatter fields (`allowed-tools`, `hooks`,
  `context: fork`, ...) that other agents ignore or only partially honor.
  Muse Code records `allowed-tools` as advisory metadata and grants nothing.
- Some skills expect MCP servers, API keys or specific tooling; read a skill's
  `SKILL.md` before trusting it.

## Licensing

Each cloned repo keeps its own license (most are MIT; the official openai and
anthropics repos carry per-skill license files). Check a skill's own
`LICENSE*` before redistributing or using commercially.
