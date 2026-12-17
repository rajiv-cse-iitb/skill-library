<h1 align="center">Awesome Muse Code</h1>

<p align="center">
  <a href="https://awesome.re"><img src="https://awesome.re/badge.svg" alt="Awesome"></a>
  <a href="https://github.com/metacpp/awesome-muse-code/pulls"><img src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg" alt="PRs welcome"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT"></a>
</p>

> A hand-picked collection of tools, extensions, skills, integrations, and learning resources for [Muse Code](https://dev.meta.ai/docs/muse-code).

Muse Code is Meta's agentic coding companion. This list focuses on resources that make it easier to learn, extend, integrate, and operate Muse Code in real-world development workflows.

The ecosystem is young, so the list favors relevance and substance over raw size. If something is missing, [contributions are welcome](#contributing).

---

## Contents

- [Start Here](#start-here)
- [Official Resources](#official-resources)
- [Plugins](#plugins)
- [MCP Servers](#mcp-servers)
- [Agents & Workflows](#agents--workflows)
- [Clients & Editor Integrations](#clients--editor-integrations)
- [SDK & Muse Session Protocol](#sdk--muse-session-protocol)
- [Model Providers & Proxies](#model-providers--proxies)
- [Developer Tools](#developer-tools)
  - [Status & Observability](#status--observability)
  - [Session Management & Migration](#session-management--migration)
  - [Sandboxing & Security](#sandboxing--security)
  - [Packaging & Distribution](#packaging--distribution)
- [Network & Connectivity](#network--connectivity)
- [Guides, Tutorials & Examples](#guides-tutorials--examples)
- [Contributing](#contributing)
- [License](#license)

---

## Start Here

The shortest path from installation to a useful Muse Code workflow. Beginner-friendly setup guides, practical introductions, and essential first-run references belong here.

- [Muse Code documentation](https://dev.meta.ai/docs/muse-code) - Install Muse Code and learn the core product workflow.
- [SDK quickstart](https://meta-models.github.io/muse-code-sdk/next/guides/quickstart/) - Build and run a minimal client that controls a Muse Code session.

## Official Resources

- [Authentication](https://dev.meta.ai/docs/muse-code/auth) - Browser login and API-key authentication for local and headless sessions.
- [Changelog](https://dev.meta.ai/docs/muse-code/changelog) - Product releases, new features, and behavior changes.
- [Configuration](https://dev.meta.ai/docs/muse-code/configuration) - User and project settings, providers, models, and environment configuration.
- [Extending Muse Code](https://dev.meta.ai/docs/muse-code/extending) - Official overview of skills, hooks, plugins, MCP servers, and headless use.
- [Interactive Mode](https://dev.meta.ai/docs/muse-code/interactive) - Interactive commands, input modes, and voice features.
- [Permissions & Sandboxing](https://dev.meta.ai/docs/muse-code/permissions) - Approval policies, trust scopes, and sandbox behavior.
- [Rewind](https://dev.meta.ai/docs/muse-code/rewind) - Restore a session to a safe point in its event log.
- [Session Messaging](https://dev.meta.ai/docs/muse-code/session-messaging) - Communication between concurrent Muse Code sessions.
- [Subscriptions](https://dev.meta.ai/docs/muse-code/subscriptions) - Usage plans, account setup, and billing options.
- [Workflows](https://dev.meta.ai/docs/muse-code/workflows) - Orchestrate and manage teams of specialized subagents.
- [Muse Code Developer Docs](https://meta-models.github.io/muse-code-sdk/) - Guides and references for the SDK, Muse Session Protocol, extensions, and plugins.
- [Muse Code SDK](https://github.com/meta-models/muse-code-sdk) - Official TypeScript SDK and protocol definitions for building clients that drive Muse Code sessions. ![GitHub stars](https://img.shields.io/github/stars/meta-models/muse-code-sdk?style=flat-square)

## Plugins

Installable Muse Code plugins and plugin collections. Prefer entries with clear setup instructions, a focused purpose, and an actively maintained source repository.

- [Agentic Control Plane for Muse Code](https://github.com/agentic-control-plane/muse-code-acp-plugin) - Native Muse plugin that policy-checks tool calls before execution, scans outputs afterward, and records decisions in an audit log. Currently tracks Muse's experimental plugin and hook interfaces; interactive sessions fail open with a warning when the control plane is unavailable, while unattended runs fail closed.<br>
  <img src="https://img.shields.io/github/last-commit/agentic-control-plane/muse-code-acp-plugin?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/agentic-control-plane/muse-code-acp-plugin?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/agentic-control-plane/muse-code-acp-plugin?style=flat-square" alt="GitHub stars">

- [oh-my-musecode](https://github.com/hypery11/oh-my-musecode) - Curated content bundle and thin CLI for Meta Muse Code: 35 skills, 3 slash commands, 8 hooks, an in-binary MCP server, themes, and settings profiles, installed through Muse's own plugin and config surface. Every write into Muse's directories is recorded in an ownership ledger, so `omm uninstall` removes it cleanly.<br>
  <img src="https://img.shields.io/github/last-commit/hypery11/oh-my-musecode?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/hypery11/oh-my-musecode?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/hypery11/oh-my-musecode?style=flat-square" alt="GitHub stars">

- [Happy Memes](https://github.com/slopus/happy-meme-plugin) - Skills-only plugin that turns a news story, launch, or everyday moment into a postable image meme, with a Muse Code manifest and marketplace install via Muse's experimental plugin system.<br>
  <img src="https://img.shields.io/github/last-commit/slopus/happy-meme-plugin?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/slopus/happy-meme-plugin?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/slopus/happy-meme-plugin?style=flat-square" alt="GitHub stars">

- [HydraDB for Muse Code](https://github.com/hydra-db/hydradb-muse-code-plugin) - Persistent cross-session memory for Muse Code backed by HydraDB: agent-invoked recall through an MCP server and slash-command skills, plus hooks that auto-capture completed turns and sync workspace docs on session lifecycle events. Hooks cannot inject context back to the model, so recall is agent-invoked rather than automatic.<br>
  <img src="https://img.shields.io/github/last-commit/hydra-db/hydradb-muse-code-plugin?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/hydra-db/hydradb-muse-code-plugin?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/hydra-db/hydradb-muse-code-plugin?style=flat-square" alt="GitHub stars">

- [Mojulo for Muse Code](https://github.com/zombico/mojulo-muse-code) - Native Muse Code plugin (`.muse-plugin/plugin.json` plus a `marketplace.json` catalog entry) that generates deterministic 3D content from conversation through a skill and a pinned local bootstrap of mojulo@3.0.0; verified on Muse Code 1.4.3 with no hosted service involved.<br>
  <img src="https://img.shields.io/github/last-commit/zombico/mojulo-muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/zombico/mojulo-muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/zombico/mojulo-muse-code?style=flat-square" alt="GitHub stars">

- [oh-my-musecode](https://github.com/siddicky/oh-my-musecode) - Independent OMC-style gated delivery harness for the Muse Code CLI (`muse`): a `deep-interview → ralplan → ralph` pipeline plus parallel persona `team` subagents and `cancel`, respecting Muse's approval, sandbox, trust and audit model. Ships a native Muse plugin manifest with an npm-installer fallback to `muse skills install` and committed live-binary probe evidence.<br>
  <img src="https://img.shields.io/github/last-commit/siddicky/oh-my-musecode?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/siddicky/oh-my-musecode?style=flat-square" alt="GitHub stars">

- [muse-code-memory](https://github.com/cbuntingde/muse-code-memory) - Plugin that gives Muse Code automatic cross-session memory: hook-driven capture of durable facts as proposals with approval and expiry, SQLite FTS5 BM25-hybrid RAG recall across global, project-personal, and project-shared scopes, and secret redaction before filing. Ships 4 MCP tools, 8 slash commands, and a CLI on one implementation; zero dependencies, with live verification on Muse 1.4.7 and 197 passing tests reported by the author.<br>
  <img src="https://img.shields.io/github/last-commit/cbuntingde/muse-code-memory?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/cbuntingde/muse-code-memory?style=flat-square" alt="GitHub stars">

- [muse-context-persistence](https://github.com/alfonsodg/muse-context-persistence) - Muse Code plugin that re-injects a project's `AGENTS.md` context after session compaction, using a pre/post-compaction two-hook pattern based on the Memwyre persistent-memory pattern, so project rules dropped when older conversation is summarized are restored.<br>
  <img src="https://img.shields.io/github/last-commit/alfonsodg/muse-context-persistence?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/alfonsodg/muse-context-persistence?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/alfonsodg/muse-context-persistence?style=flat-square" alt="GitHub stars">

- [Sparkguard](https://github.com/ReARCLabs/sparkguard) - Muse Code plugin that records rules the user states in plain language during a session, blocks a later tool call that would break one while quoting the original rule and date, and can undo file edits. The author reports captures on Muse Code 1.4.13, 20 passing tests, and 68 of 70 bypass cases blocked.<br>
  <img src="https://img.shields.io/github/last-commit/ReARCLabs/sparkguard?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/ReARCLabs/sparkguard?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/ReARCLabs/sparkguard?style=flat-square" alt="GitHub stars">

- [Cleanroom](https://github.com/zariffromlatif/muse-cleanroom) - Muse Code plugin that enforces Meta's Agents Rule of Two at runtime through lifecycle hooks: when a session would combine untrusted input, a secret read from a file such as `.env`, and an external action, it tracks the secret through encodings such as base64, hex and URL-encoding and hands the risky step to a fresh subagent that holds no secrets. Built during the Meta Global AI Developer Hackathon.<br>
  <img src="https://img.shields.io/github/last-commit/zariffromlatif/muse-cleanroom?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/zariffromlatif/muse-cleanroom?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/zariffromlatif/muse-cleanroom?style=flat-square" alt="GitHub stars">

- [AI Handoff](https://github.com/CloudCorpRecords/ai-handoff) - Muse Code plugin that lets Muse Code and Claude Code hand work to each other through one shared append-only `docs/AI_HANDOFF.md` file per repository, instead of the human relaying between them. Ships an MCP server with `handoff_read`, `handoff_append`, `handoff_ask`, `handoff_answer` and `handoff_status` tools, a skill, three slash commands, and scripts that wake the other agent headless to answer open questions.<br>
  <img src="https://img.shields.io/github/last-commit/CloudCorpRecords/ai-handoff?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/CloudCorpRecords/ai-handoff?style=flat-square" alt="GitHub stars">

- [muse-supermemory](https://github.com/supermemoryai/muse-supermemory) - Muse Code plugin for persistent cross-session memory powered by Supermemory: injects past project context at session start through hooks and an MCP proxy, installable from the Supermemory marketplace; requires Muse Code 1.3+ with plugins enabled.<br>
  <img src="https://img.shields.io/github/last-commit/supermemoryai/muse-supermemory?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/supermemoryai/muse-supermemory?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/supermemoryai/muse-supermemory?style=flat-square" alt="GitHub stars">

- [LitMuse](https://github.com/wjgoarxiv/litmuse) - Muse Code plugin installed via npm that gives sessions a plan-before-edit habit: a status card, automatic handoff notes, and checks of what was built, so the next session starts where the previous one stopped.<br>
  <img src="https://img.shields.io/github/last-commit/wjgoarxiv/litmuse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/wjgoarxiv/litmuse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/wjgoarxiv/litmuse?style=flat-square" alt="GitHub stars">

- [muse-flow](https://github.com/cbuntingde/muse-flow) - Compact skills framework for Muse Code that routes a request through six phased skills with review gates and decision records, installable from its own plugin marketplace.<br>
  <img src="https://img.shields.io/github/last-commit/cbuntingde/muse-flow?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/cbuntingde/muse-flow?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/cbuntingde/muse-flow?style=flat-square" alt="GitHub stars">
- [Bypass](https://github.com/Bypass-Labs/bypass) - Native Muse Code plugin and standalone CLI for security testing: Muse Code investigates source code and running apps while Bypass enforces approved scope, records evidence, and turns supported proofs into repeatable security tests; the CLI can also run against the Meta Model API or a self-hosted Muse Spark Open / Muse Glimmer endpoint. Built for the Startup Track of the Meta Global AI Developer Hackathon.<br>
  <img src="https://img.shields.io/github/last-commit/Bypass-Labs/bypass?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Bypass-Labs/bypass?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Bypass-Labs/bypass?style=flat-square" alt="GitHub stars">

- [muse-maestro](https://github.com/dirtysouthalpha/muse-maestro) - Seven native Muse Code plugins that add a safety floor to unattended (`--yolo`) sessions: guardrails against destructive commands, proof-before-done checks, a context-window watch, session memory, secret hygiene, and token/cost telemetry; fail-open by design and verified against Muse Code 1.3.0.<br>
  <img src="https://img.shields.io/github/last-commit/dirtysouthalpha/muse-maestro?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/dirtysouthalpha/muse-maestro?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/dirtysouthalpha/muse-maestro?style=flat-square" alt="GitHub stars">

- [Muse Coding Kit](https://github.com/manijx/musescod) - Indonesian-language rules, skills and eval kit for Muse Code: a standing agent constitution plus six ready skills (reproduce, build, integrate, review, deliver, browser-session) and 14 graded eval tasks that push the agent to reproduce and prove results instead of guessing; installs with `muse skills install`.<br>
  <img src="https://img.shields.io/github/last-commit/manijx/musescod?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/manijx/musescod?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/manijx/musescod?style=flat-square" alt="GitHub stars">

- [OpenTag plugins](https://github.com/mar3co/opentag-plugins) - Plugin that connects Muse Code to OpenTag: messages with contacts' assistants and the Claude Code and Codex sessions on paired Macs, through a `.muse-plugin/` manifest and a skill installed from the repo's marketplace. The Muse Code plugin carries the skill only, so the OpenTag MCP endpoint is added to Muse settings by hand (plugin MCP servers cannot use OAuth).<br>
  <img src="https://img.shields.io/github/last-commit/mar3co/opentag-plugins?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/mar3co/opentag-plugins?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/mar3co/opentag-plugins?style=flat-square" alt="GitHub stars">

- [taskrock](https://github.com/tailrocks/taskrock-plugins) - Plugin for Muse Code (also Claude Code, Codex, Grok Build and Antigravity) that plans work as GitHub initiatives, epics and tasks, builds one planned issue through to its pull request, and drives a whole initiative through review and merge; five skills plus a `taskrock` CLI, installed from the repo's marketplace with `muse plugins marketplace add`.<br>
  <img src="https://img.shields.io/github/last-commit/tailrocks/taskrock-plugins?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/tailrocks/taskrock-plugins?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/tailrocks/taskrock-plugins?style=flat-square" alt="GitHub stars">

- [meta-wearables-webapp](https://github.com/meta/meta-wearables-webapp) - Official Meta AI toolkit for building web apps for Meta Ray-Ban Display glasses, installable in Muse Code from its plugin marketplace (`muse plugins marketplace add meta-wearables https://github.com/meta/meta-wearables-webapp`), with a companion game plugin and a shared Wearables MCP server for current Web Apps docs. Also ships plugins for Claude Code, Codex, and Cursor.<br>
  <img src="https://img.shields.io/github/last-commit/meta/meta-wearables-webapp?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/meta/meta-wearables-webapp?style=flat-square" alt="GitHub stars">

## MCP Servers

Model Context Protocol servers with documented Muse Code setup or a particularly strong fit for coding workflows. General-purpose MCP servers should be included only when the Muse-specific integration is clear.

- [Muse Code Bridge](https://github.com/danny-hines/muse-code-bridge) - Local MCP bridge and skill collection for consulting, reviewing with, or delegating implementation to Muse Code from Codex and ChatGPT desktop. Supports continued Muse sessions through either a Muse subscription or an explicit API key.<br>
  <img src="https://img.shields.io/github/last-commit/danny-hines/muse-code-bridge?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/danny-hines/muse-code-bridge?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/danny-hines/muse-code-bridge?style=flat-square" alt="GitHub stars">

- [Muse-Code-Bridge-plugin](https://github.com/stts0919/Muse-Code-Bridge-plugin) - Independent community skill and local MCP plugin that runs an account-authenticated Muse Code session (via `muse serve`) from a Codex conversation: retained workspace sessions, explicit approval handling, and a subscription usage monitor. Strips key-bearing env vars from the Muse child process and refuses model turns until Muse reports an account login.<br>
  <img src="https://img.shields.io/github/last-commit/stts0919/Muse-Code-Bridge-plugin?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/stts0919/Muse-Code-Bridge-plugin?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/stts0919/Muse-Code-Bridge-plugin?style=flat-square" alt="GitHub stars">

- [ori-muse-connector](https://github.com/orgenix-ai/ori-muse-connector) - MCP connector that hands an app idea from a Muse Code session to Ori, Orgenix's hosted app-building service: its `start_app_with_ori` tool returns a one-time link that opens Ori with the idea loaded, and nothing is built or charged until the user signs up in Ori. Built for the Meta Global AI Developer Hackathon; the repo states the public endpoint opens on November 1, 2026, with sign-in and app-status tools still to come.<br>
  <img src="https://img.shields.io/github/last-commit/orgenix-ai/ori-muse-connector?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/orgenix-ai/ori-muse-connector?style=flat-square" alt="GitHub stars">

- [Ori for Muse](https://github.com/orgenix-ai/ori-for-muse) - MCP server implementation that hands an app idea from Muse Code to Ori, Orgenix's hosted app-building service: the `start_app_with_ori` tool returns a one-time link that opens Ori with the idea loaded, and the `app_status` tool lists app stage and pending actions after signing in once with `muse mcp login ori`. Built for the Meta Global AI Developer Hackathon; the repo states the hosted endpoint opens on November 1, 2026.<br>
  <img src="https://img.shields.io/github/last-commit/orgenix-ai/ori-for-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/orgenix-ai/ori-for-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/orgenix-ai/ori-for-muse?style=flat-square" alt="GitHub stars">

- [muse-mcp](https://github.com/gustavomunix/muse-mcp) - MCP server (stdio) that lets OpenCode and Claude Code delegate work to the Muse Code CLI via `muse exec`: one-shot turns, session resume, status, and session export, reusing the CLI's own login, model routing, and sandbox instead of API keys.<br>
  <img src="https://img.shields.io/github/last-commit/gustavomunix/muse-mcp?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/gustavomunix/muse-mcp?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/gustavomunix/muse-mcp?style=flat-square" alt="GitHub stars">

## Agents & Workflows

Agent configurations, orchestration patterns, reusable workflows, and task-specific setups that are tested with Muse Code.

- [Mjolnir](https://github.com/BrokkAi/mjolnir) - Open-source meta-harness for managing Muse Code and other coding agents with durable sessions, isolated environments, account and quota controls, and remote access from a terminal or web interface.<br>
  <img src="https://img.shields.io/github/last-commit/BrokkAi/mjolnir?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/BrokkAi/mjolnir?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/BrokkAi/mjolnir?style=flat-square" alt="GitHub stars">

- [muse](https://github.com/jellologic/claude-code-muse) - Claude Code plugin that offloads bulk coding work to Muse Code workers in isolated git worktrees. Each worker is supervised by a Claude agent that reads the patch, runs the acceptance check itself, and sends the worker back with defects until the patch passes.<br>
  <img src="https://img.shields.io/github/last-commit/jellologic/claude-code-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/jellologic/claude-code-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/jellologic/claude-code-muse?style=flat-square" alt="GitHub stars">

- [clawmuse](https://github.com/codezzium/clawmuse) - Claude Code plugin that hands research and test runs to Muse (the `muse` CLI) so Claude spends fewer tokens. A `bin/muse-ask` helper runs `muse exec --json` headless and returns only the final report, while hooks and skills govern when Claude delegates.<br>
  <img src="https://img.shields.io/github/last-commit/codezzium/clawmuse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/codezzium/clawmuse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/codezzium/clawmuse?style=flat-square" alt="GitHub stars">

- [dsh-muse-subagent](https://github.com/Pascapone/dsh-muse-subagent) - DeepSeek Harness bundle that exposes an authenticated Muse Code CLI as a one-shot `subagent_muse` tool. Runs `muse exec --json` in the parent session's workspace with native or WSL execution, approval-mode-never sandbox defaults, and Windows path translation.<br>
  <img src="https://img.shields.io/github/last-commit/Pascapone/dsh-muse-subagent?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/Pascapone/dsh-muse-subagent?style=flat-square" alt="GitHub stars">

- [Locust](https://github.com/automatedworkflowllc-design/locust) - Multi-agent team runner on your own machine: Claude Code, Codex, Cursor, Copilot, OpenCode, Antigravity, and Muse Code side by side, each teammate running on the models you pick. Not the load-testing tool; Windows and Mac installers ship from a companion releases repo.<br>
  <img src="https://img.shields.io/github/last-commit/automatedworkflowllc-design/locust?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/automatedworkflowllc-design/locust?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/automatedworkflowllc-design/locust?style=flat-square" alt="GitHub stars">

- [opencode-delegate](https://github.com/Sighton-GH/opencode-delegate) - Claude Code plugin and marketplace that delegates settled implementation work to opencode's free models (Muse Spark 1.3 by default) in a git worktree: Claude plans and writes the spec, the opencode worker implements, Claude reviews and merges.<br>
  <img src="https://img.shields.io/github/last-commit/Sighton-GH/opencode-delegate?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Sighton-GH/opencode-delegate?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Sighton-GH/opencode-delegate?style=flat-square" alt="GitHub stars">

- [claude-muse-mentor](https://github.com/sjvrensburg/claude-muse-mentor) - Claude Code plugin with a Python bridge daemon for a mentor loop in which Claude plans and reviews while Muse Code implements in one ongoing session: the bridge holds `muse serve` open over MSP on stdio, exposes seven `muse_*` tools to Claude, routes Muse approval requests to Claude or to the user in a `/mentor` pane, and reserves risky commands (secrets, sudo, `git push`, destructive deletes, paths outside the workspace) for the user alone.<br>
  <img src="https://img.shields.io/github/last-commit/sjvrensburg/claude-muse-mentor?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/sjvrensburg/claude-muse-mentor?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/sjvrensburg/claude-muse-mentor?style=flat-square" alt="GitHub stars">

- [Torpor for Muse Code](https://github.com/Kylne700/torpor-muse) - Muse Code hook tool that turns plain-language statements of what works into generated checks, runs them at the end of later turns, and reports failures to the agent before its turn ends so it can fix them in the same turn; built for the Meta Global AI Developer Hackathon.<br>
  <img src="https://img.shields.io/github/last-commit/Kylne700/torpor-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Kylne700/torpor-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Kylne700/torpor-muse?style=flat-square" alt="GitHub stars">

- [VisioPatch](https://github.com/yashvantatk/visiopatch) - Visual bug pipeline for Muse Code: renders buggy and fixed builds in a browser, segments the difference with SAM, diagnoses the root cause with Muse Wonder, generates failing-then-passing tests, and repairs through `muse exec` in isolated worktrees with gated verification; benchmarked on six Kaplay repro cases.<br>
  <img src="https://img.shields.io/github/last-commit/yashvantatk/visiopatch?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/yashvantatk/visiopatch?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/yashvantatk/visiopatch?style=flat-square" alt="GitHub stars">
- [muse-lanes](https://github.com/alexanderradahl/muse-lanes) - Claude Code plugin that runs Meta's Muse CLI (`muse exec`) agents as supervised background lanes: a detached supervisor runs each lane to completion with retries, runs an acceptance command, and wakes the originating session once with a summary.<br>
  <img src="https://img.shields.io/github/last-commit/alexanderradahl/muse-lanes?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/alexanderradahl/muse-lanes?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/alexanderradahl/muse-lanes?style=flat-square" alt="GitHub stars">

- [delegate-to-muse](https://github.com/troioi-vn/muse-skill) - Claude Code skill for handing repository work to Muse Code: Claude picks the task, writes the handoff prompt, and reviews the diff, while Muse implements and runs the tests, with checks for workspace trust, session IDs, and tests that pass by construction.<br>
  <img src="https://img.shields.io/github/last-commit/troioi-vn/muse-skill?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/troioi-vn/muse-skill?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/troioi-vn/muse-skill?style=flat-square" alt="GitHub stars">

- [muse-squad](https://github.com/tenantegroup/muse-squad) - Named squad members, slash commands, and a self-hosted MCP server for Muse Code: one TOML file defines providers and squad members, every generation or review call is scoped to a named member, and nothing is marked done until a verification gate passes.<br>
  <img src="https://img.shields.io/github/last-commit/tenantegroup/muse-squad?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/tenantegroup/muse-squad?style=flat-square" alt="GitHub stars">

- [mc-base](https://github.com/zylimit/mc-base) - Cross-platform distribution of the cc-base agent scaffold for Muse Code via zero-copy symlinks: rules, hooks, skills, and subagents install into a project without copying files, with a transactional installer CLI for Windows, WSL, Linux, and macOS.<br>
  <img src="https://img.shields.io/github/last-commit/zylimit/mc-base?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/zylimit/mc-base?style=flat-square" alt="GitHub stars">

- [muse-skills](https://github.com/gustavomunix/muse-skills) - Two skills for delegating code work to Muse Code via `muse exec` from any coding agent: a lean single-task delegation skill and a full orchestration skill that plans a multi-item job and runs Muse agents in parallel disposable worktrees with suite gates and review loops. Companion to the author's `muse-mcp` execution server.<br>
  <img src="https://img.shields.io/github/last-commit/gustavomunix/muse-skills?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/gustavomunix/muse-skills?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/gustavomunix/muse-skills?style=flat-square" alt="GitHub stars">

- [congestion-control](https://github.com/m15079hn/congestion-control) - Muse skill for keeping parallel agent workloads from overwhelming their host: signal-based congestion detection (levels 0-3), level-linked concurrency caps, and surge discipline with a local stop flag, plus a reference implementation and a replay backtest of the incident that motivated it. The SKILL.md format is shared with Claude Code and other agent runtimes.<br>
  <img src="https://img.shields.io/github/last-commit/m15079hn/congestion-control?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/m15079hn/congestion-control?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/m15079hn/congestion-control?style=flat-square" alt="GitHub stars">

- [vibesmith](https://github.com/ozanilbey/vibesmith) - Product-question scaffolder for coding agents with a dedicated Muse Code adapter (`--agent muse` / `@vibesmith/muse`): it asks the product questions an agent would otherwise guess, then writes the answers into `AGENTS.md`, `.muse/hooks.json` hook scripts, and `.agents/skills/`, with rules deciding and hooks enforcing. Also targets Claude Code, Codex, Grok Build, and Gemini CLI from the same command.<br>
  <img src="https://img.shields.io/github/last-commit/ozanilbey/vibesmith?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/ozanilbey/vibesmith?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/ozanilbey/vibesmith?style=flat-square" alt="GitHub stars">

## Clients & Editor Integrations

Desktop and web clients, editor extensions, ACP adapters, and other interfaces for working with Muse Code outside its default experience.

- [Helicon](https://helicon.sh/) by [Harjot Singh Rana](https://github.com/HarjjotSinghh) - Free, MIT-licensed desktop and web client for Muse Code. Brings projects, session history, inline diffs, approvals, API-rate cost estimates, and remote-daemon access into one UI; ships installers for Windows and macOS, with Linux available from [source](https://github.com/HarjjotSinghh/helicon).<br>
  <img src="https://img.shields.io/github/last-commit/HarjjotSinghh/helicon?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/HarjjotSinghh/helicon?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/HarjjotSinghh/helicon?style=flat-square" alt="GitHub stars">

- [Ancilla](https://github.com/aleff-ferreira/ancilla) - Open-source desktop and web companion for Meta's Muse Code CLI: groups agent threads by project folder and lets you read, resume, steer, and approve them without the terminal UI, talking to the local `muse` CLI over the Muse Session Protocol with state in a local SQLite file. MIT-licensed fork of Helicon, unaffiliated with Meta.<br>
  <img src="https://img.shields.io/github/last-commit/aleff-ferreira/ancilla?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/aleff-ferreira/ancilla?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/aleff-ferreira/ancilla?style=flat-square" alt="GitHub stars">

- [mortiφ](https://github.com/Aeroknight786/mortiphi) - Focused local browser GUI for an existing Muse Code installation. Supports projects and sessions, queued or steered tasks, approvals, model and permission settings, file references, and working-tree changes while leaving Muse as the source of truth.<br>
  <img src="https://img.shields.io/github/last-commit/Aeroknight786/mortiphi?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/Aeroknight786/mortiphi?style=flat-square" alt="GitHub stars">

- [Muse Code for VS Code](https://github.com/corona10/muse-code-vscode) by [corona10](https://github.com/corona10) - Unofficial native VS Code chat interface with editor context, file mentions, inline diffs, approvals, durable sessions, worktrees, subagents, and Muse model and reasoning controls. Connects to `muse serve` over MSP.<br>
  <img src="https://img.shields.io/github/last-commit/corona10/muse-code-vscode?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/corona10/muse-code-vscode?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/corona10/muse-code-vscode?style=flat-square" alt="GitHub stars">

- [muse-code-acp](https://github.com/bex-co/muse-code-acp) - Unofficial Agent Client Protocol adapter that makes Muse Code available in ACP clients such as Zed and VS Code. Uses the official Muse Code SDK and covers streaming, session resume, approvals, file changes, workflows, and client-provided MCP servers.<br>
  <img src="https://img.shields.io/github/last-commit/bex-co/muse-code-acp?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/bex-co/muse-code-acp?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/bex-co/muse-code-acp?style=flat-square" alt="GitHub stars">

- [muse-acp](https://github.com/BrokkAi/muse-acp) - Dependency-free Rust adapter that connects Muse Code's native session protocol to ACP clients, with documented setup for Zed, IntelliJ IDEA, and other JetBrains IDEs. Preserves Muse sessions, streaming, cancellation, configuration, and approval flows.<br>
  <img src="https://img.shields.io/github/last-commit/BrokkAi/muse-acp?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/BrokkAi/muse-acp?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/BrokkAi/muse-acp?style=flat-square" alt="GitHub stars">

- [muse-acp](https://github.com/1broseidon/muse-acp) - Rust ACP agent that runs `muse serve` behind itself and translates between ACP and MSP, so Muse Code works in Zed, Hotline, and other ACP clients on the user's Muse subscription login. Maps ACP sessions, prompts, permissions, and model/effort options onto MSP, offers a terminal "Log in with Meta" auth method, and strips `META_API_KEY` from the serve host's environment so the account login is used.<br>
  <img src="https://img.shields.io/github/last-commit/1broseidon/muse-acp?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/1broseidon/muse-acp?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/1broseidon/muse-acp?style=flat-square" alt="GitHub stars">

- [muse-acp](https://github.com/sanjay3290/muse-acp) - TypeScript ACP adapter that bridges Agent Client Protocol to Muse Session Protocol over stdio JSON-RPC, so Muse Code works in ACP clients such as Zed. Maps sessions, streaming deltas, tool calls, approvals, and cancellation onto MSP turns on a spawned `muse serve` host.<br>
  <img src="https://img.shields.io/github/last-commit/sanjay3290/muse-acp?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/sanjay3290/muse-acp?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/sanjay3290/muse-acp?style=flat-square" alt="GitHub stars">

- [Muse Code plugin for Claude Code](https://github.com/rtravellin/muse-code-plugin-cc) - Claude Code marketplace plugin that drives Meta's Muse Code 1.3 from a Claude session: read-only reviews, structured critiques, task delegation to Muse subagents, background runs, and one-way session transfer, all documented with a captured real-session demo.<br>
  <img src="https://img.shields.io/github/last-commit/rtravellin/muse-code-plugin-cc?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/rtravellin/muse-code-plugin-cc?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/rtravellin/muse-code-plugin-cc?style=flat-square" alt="GitHub stars">

- [baaz](https://github.com/latekaapi/baaz) - Native macOS client for Muse Code built with gpui (Rust): approvals, questions, plans, and tool output drawn as interface elements rather than printed as terminal text.<br>
  <img src="https://img.shields.io/github/last-commit/latekaapi/baaz?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/latekaapi/baaz?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/latekaapi/baaz?style=flat-square" alt="GitHub stars">

- [muse-for-opencode](https://github.com/CBannink/muse-for-opencode) - Routes OpenCode coder/reviewer agents through a Muse coding subscription. No server component; requires an authenticated Muse Code installation.<br>
  <img src="https://img.shields.io/github/last-commit/CBannink/muse-for-opencode?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/CBannink/muse-for-opencode?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/CBannink/muse-for-opencode?style=flat-square" alt="GitHub stars">

- [opencode-muse-code](https://github.com/swalker326/opencode-muse-code) - OpenCode plugin that registers a `muse-code` provider so OpenCode runs on a Meta Muse Code subscription. Discovers Muse Spark models from the account catalog with reasoning-effort variants, resolves credentials from the Muse OAuth login, macOS keychain, or config, and refreshes models and login state every 30 minutes.<br>
  <img src="https://img.shields.io/github/last-commit/swalker326/opencode-muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/swalker326/opencode-muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/swalker326/opencode-muse-code?style=flat-square" alt="GitHub stars">

- [opencode-muse](https://github.com/rasyidrafi/opencode-muse) - OpenCode plugin that runs Muse Code as a language model inside OpenCode: OpenCode owns the agent loop and executes the tools while Muse answers turns and calls them through a per-session MCP bridge, via `@muse-code/sdk` → `muse serve` (MSP), so approvals, compaction, and resuming work under OpenCode. Requires OpenCode v2.2+ and a signed-in Muse Code CLI 1.4.x.<br>
  <img src="https://img.shields.io/github/last-commit/rasyidrafi/opencode-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/rasyidrafi/opencode-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/rasyidrafi/opencode-muse?style=flat-square" alt="GitHub stars">

- [muse-openclaw](https://github.com/stricker67-ai/muse-openclaw) - Setup script and provider config to use Meta's Muse Spark models in OpenClaw authenticated by Muse Code's browser OAuth login, without a separate API key or plugin. Documents how the credential minted by `muse login` works as a Bearer <redacted> the OpenAI-compatible Model API endpoint.<br>
  <img src="https://img.shields.io/github/last-commit/stricker67-ai/muse-openclaw?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/stricker67-ai/muse-openclaw?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/stricker67-ai/muse-openclaw?style=flat-square" alt="GitHub stars">

- [Muse Code Desktop](https://github.com/srikantmehra57/muse-code) by [srikantmehra57](https://github.com/srikantmehra57) - Native desktop command center (Tauri 2) for the Muse Code CLI: organizes workspaces and sessions, streams agent activity with approvals and reasoning controls, and reviews changed files and diffs. Independent open-source project, not affiliated with Meta; requires the official `muse` CLI plus a Muse Code subscription or API key.<br>
  <img src="https://img.shields.io/github/last-commit/srikantmehra57/muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/srikantmehra57/muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/srikantmehra57/muse-code?style=flat-square" alt="GitHub stars">

- [muse-desktop](https://github.com/EtienneLescot/muse-desktop) by [EtienneLescot](https://github.com/EtienneLescot) - Desktop app for Meta's Muse Code coding agent with opt-in computer use: lets it see the screen and drive Windows apps. Works with the installed `muse` CLI.<br>
  <img src="https://img.shields.io/github/last-commit/EtienneLescot/muse-desktop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/EtienneLescot/muse-desktop?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/EtienneLescot/muse-desktop?style=flat-square" alt="GitHub stars">

- [ai-code-interface.el](https://github.com/tninja/ai-code-interface.el) - Unified Emacs interface (MELPA package) for coding-agent CLIs with documented Muse Code support: customizable executable, session resume via `muse resume`, and per-CLI configuration.<br>
  <img src="https://img.shields.io/github/last-commit/tninja/ai-code-interface.el?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/tninja/ai-code-interface.el?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/tninja/ai-code-interface.el?style=flat-square" alt="GitHub stars">

- [Muse Code Desktop](https://github.com/bcnissley/muse-code-desktop) by [bcnissley](https://github.com/bcnissley) - Windows desktop app (Tauri 2 + React) hosting the Muse Code CLI: chat-style composer that streams `muse exec --json` events into chat bubbles, an embedded real pseudoterminal drawer for the full interactive CLI (including its login flow), tool timeline, voice input, and a side-by-side Muse (`muse.ai`) panel. Dark mode only.<br>
  <img src="https://img.shields.io/github/last-commit/bcnissley/muse-code-desktop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/bcnissley/muse-code-desktop?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/bcnissley/muse-code-desktop?style=flat-square" alt="GitHub stars">

- [Muse Desktop](https://github.com/artfckt/muse-code-desktop) by [artfckt](https://github.com/artfckt) - Modern desktop workspace powered by the installed Muse Code through the official Muse SDK: reuses the `muse` CLI's own credential backend after `muse login` (credentials never copied into the renderer), streams conversations with model and reasoning controls, and packages Windows as the primary target.<br>
  <img src="https://img.shields.io/github/last-commit/artfckt/muse-code-desktop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/artfckt/muse-code-desktop?style=flat-square" alt="GitHub stars">

- [hermes-muse-code](https://github.com/TheStreamCode/hermes-muse-code) - Hermes Agent plugin that runs Meta Muse Spark models billed to the Muse Code monthly subscription. Reuses the `muse` CLI OAuth login to mint an account-bound inference key, so subscribers are not metered per token on top of the subscription.<br>
  <img src="https://img.shields.io/github/last-commit/TheStreamCode/hermes-muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/TheStreamCode/hermes-muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/TheStreamCode/hermes-muse-code?style=flat-square" alt="GitHub stars">

- [hermes-muse-harness](https://github.com/SnoobieJunes/hermes-muse-harness) - Hermes plugin that drives a local Muse Code session over MSP (`muse serve`) through a `muse_turn` tool and a `/muse` slash command, keeping Muse Wonder Full inside the Muse harness rather than Hermes's own inference loop. It can attach loopback MCP servers to a turn, withholds `META_API_KEY` on the first attempt so subscription billing is tried first, and retries once on pay-as-you-go only after an MSP quota error.<br>
  <img src="https://img.shields.io/github/last-commit/SnoobieJunes/hermes-muse-harness?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/SnoobieJunes/hermes-muse-harness?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/SnoobieJunes/hermes-muse-harness?style=flat-square" alt="GitHub stars">

- [dsh-muse-code](https://github.com/TheStreamCode/dsh-muse-code) - DeepSeek Harness bundle that serves Muse Spark and Muse Wonder models through a Muse Code subscription: adds a `muse-code` model route to DSH via the Meta Model API (OpenAI Responses) and a native device-code login flow that mints the account-bound inference key and stores it in the DSH credential store.<br>
  <img src="https://img.shields.io/github/last-commit/TheStreamCode/dsh-muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/TheStreamCode/dsh-muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/TheStreamCode/dsh-muse-code?style=flat-square" alt="GitHub stars">

- [Musician](https://github.com/cre-tus/Musician) - Desktop app for the Muse Code CLI: thread chat with session persistence driven by the existing CLI login, with no API keys required. Connects through `@muse-code/sdk` → MSP → `muse serve`, with automatic fallback to `muse exec`.<br>
  <img src="https://img.shields.io/github/last-commit/cre-tus/Musician?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/cre-tus/Musician?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/cre-tus/Musician?style=flat-square" alt="GitHub stars">

- [MuseDesk](https://github.com/atameric/musedesk) by [atameric](https://github.com/atameric) - Unofficial macOS desktop client for the official `muse` CLI, speaking its client-built protocol (MSP over `muse serve` stdio): streaming markdown chat, tool-call visibility, session history shared with the terminal, screenshot attachments, and model / reasoning-effort / approval controls. Unaffiliated with Meta; stores no credentials, bundles no binaries, and phones nothing home.<br>
  <img src="https://img.shields.io/github/last-commit/atameric/musedesk?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/atameric/musedesk?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/atameric/musedesk?style=flat-square" alt="GitHub stars">

- [Muse Code for Copilot](https://github.com/zelosleone/Muse-Code-For-Copilot) - Unofficial VS Code extension that spends a Meta Muse Code subscription inside GitHub Copilot Chat: sign in once through the browser, then Muse models and reasoning-effort levels appear in Copilot's model picker with live model metadata from Meta. No API key needed.<br>
  <img src="https://img.shields.io/github/last-commit/zelosleone/Muse-Code-For-Copilot?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/zelosleone/Muse-Code-For-Copilot?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/zelosleone/Muse-Code-For-Copilot?style=flat-square" alt="GitHub stars">

- [muse-code-desktop](https://github.com/anon5376/muse-code-desktop) by [anon5376](https://github.com/anon5376) - Unofficial native macOS client for the Muse Code CLI, built with SwiftUI on a local CLI transport. MIT-licensed wrapper source, unaffiliated with Meta.<br>
  <img src="https://img.shields.io/github/last-commit/anon5376/muse-code-desktop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/anon5376/muse-code-desktop?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/anon5376/muse-code-desktop?style=flat-square" alt="GitHub stars">

- [open-muse](https://github.com/jaylamping/open-muse) - OpenCode plugin that spends a Muse Code subscription inside OpenCode: registers a `muse` provider, runs a small local OpenAI-compatible proxy inside OpenCode, and drives the official `muse serve` host through the Muse Session Protocol, so prompts, streamed replies, reasoning summaries, and tool activity flow back into OpenCode under the CLI's own sign-in with no API key.<br>
  <img src="https://img.shields.io/github/last-commit/jaylamping/open-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/jaylamping/open-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/jaylamping/open-muse?style=flat-square" alt="GitHub stars">

- [gray-muse-sub](https://github.com/vstaln/gray-muse-sub) - Provider sidecar that exposes Muse Code to Gray (Command Code's agent harness) by relaying turns to the local `muse serve` MSP host: live model listing from the host with no hardcoded fallback, an OpenAI Responses-to-MSP turn relay with SSE streaming, and authentication treated as a `muse login` handshake probe.<br>
  <img src="https://img.shields.io/github/last-commit/vstaln/gray-muse-sub?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/vstaln/gray-muse-sub?style=flat-square" alt="GitHub stars">

- [Muse Desktop](https://github.com/robzilla1738/muse-desktop) by [Robert Courson](https://github.com/robzilla1738) - Unofficial macOS desktop companion for Muse Code: streams real CLI sessions through the official SDK with the CLI's own approval choices, session search, pinning and Markdown export, Git diffs, voice input via `muse voice transcribe`, and five themes. Signed and notarized DMG releases for Apple Silicon and Intel with Sparkle updates; not affiliated with Meta.<br>
  <img src="https://img.shields.io/github/last-commit/robzilla1738/muse-desktop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/robzilla1738/muse-desktop?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/robzilla1738/muse-desktop?style=flat-square" alt="GitHub stars">

- [Muse Code GUI](https://github.com/codegod100/muse-code) - Flutter GUI for Meta's Muse Code SDK organized around projects and threads: a main orchestrator thread plans work and spawns Muse subagents as worker threads that can be followed, messaged, and approved, with streaming replies and expandable tool calls. Sessions run on a cloud host through a relay that bridges WebSocket to `muse serve` over MSP; nothing executes on the local machine.<br>
  <img src="https://img.shields.io/github/last-commit/codegod100/muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/codegod100/muse-code?style=flat-square" alt="GitHub stars">

- [Muse Code Space](https://github.com/dreveman/muse-code-space) - Web sidebar and pilot backend for supervising Muse Code agents on a Muse VM: tracks multiple agents by project with live transcripts, tool calls and diffs, notifies when an agent needs attention, and lets agents exchange updates via @name mentions, on desktop or phone.<br>
  <img src="https://img.shields.io/github/last-commit/dreveman/muse-code-space?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/dreveman/muse-code-space?style=flat-square" alt="GitHub stars">

- [Muse Code CLI PWA](https://github.com/t4skb0x/muse-code-cli-pwa) - Mobile-first web gateway for remote Muse Code CLI orchestration: dispatch headless `muse exec` tasks from a phone through a Cloudflare Tunnel, with an approve mode that holds diffs in an isolated git worktree for review, a persistent operator chat log, file browsing, a terminal view, and git diff review. Python standard library only.<br>
  <img src="https://img.shields.io/github/last-commit/t4skb0x/muse-code-cli-pwa?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/t4skb0x/muse-code-cli-pwa?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/t4skb0x/muse-code-cli-pwa?style=flat-square" alt="GitHub stars">

- [Boty](https://github.com/luisjedev/boty) - Native macOS client (SwiftUI) for chatting with Muse Code agents one-to-one or in multi-agent groups, using your own Muse Code subscription through the `muse` CLI: each bot runs its own `muse` process with its own working directory and model, and the app adds Face ID / Touch ID unlock, end-to-end encryption, and QR-code pairing. Interface in Spanish.<br>
  <img src="https://img.shields.io/github/last-commit/luisjedev/boty?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/luisjedev/boty?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/luisjedev/boty?style=flat-square" alt="GitHub stars">

- [MusePilot](https://github.com/is-cream/musepilot) - macOS chat interface that drives Muse Code through `muse exec`, with model, reasoning-effort and context controls queried from the CLI and the Meta Model API rather than hardcoded. It tracks Muse Code's 5-hour usage window and queues prompts to run when capacity frees, keeps per-conversation session memory for Muse Code and Claude Code, and supports file and image attachments; a single zero-dependency Python script.<br>
  <img src="https://img.shields.io/github/last-commit/is-cream/musepilot?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/is-cream/musepilot?style=flat-square" alt="GitHub stars">

- [Muse Code GUI](https://github.com/refighdev/muse-code-gui-rtl-support) - Desktop and web interface for the Muse Code CLI with first-class right-to-left support for Persian, Arabic and Hebrew: direction is decided per text block, so mixed RTL/LTR messages, lists and tables render correctly while code stays left-to-right. Groups projects and threads by working directory, shows readable approvals and inline diffs with a file viewer, and talks to `muse serve` through `@muse-code/sdk` (MSP) with state in a local SQLite file.<br>
  <img src="https://img.shields.io/github/last-commit/refighdev/muse-code-gui-rtl-support?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/refighdev/muse-code-gui-rtl-support?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/refighdev/muse-code-gui-rtl-support?style=flat-square" alt="GitHub stars">

- [Muse Remote](https://github.com/gabsvm/muse-remote) - Unofficial remote companion for Muse Code: a Node.js MSP-to-HTTP bridge plus a mobile-first PWA, with in-progress Kotlin Multiplatform clients for Android and desktop, to browse and resume sessions, send prompts, inspect streamed output, and approve requests from a phone or another machine. Secure access via Tailscale Serve, Cloudflare Access, or LAN pairing with QR-based TLS certificate pinning.<br>
  <img src="https://img.shields.io/github/last-commit/gabsvm/muse-remote?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/gabsvm/muse-remote?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/gabsvm/muse-remote?style=flat-square" alt="GitHub stars">

- [Lascoria](https://github.com/kabudu/lascoria) - Spatial desktop workspace for Muse Code: a canvas map of parallel sessions and their tasks, with an attention queue for questions, approvals and failures, plus transcripts, diffs and test evidence. Built on the official Muse SDK with a Rust supervisor; local control only, with no remote server.<br>
  <img src="https://img.shields.io/github/last-commit/kabudu/lascoria?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/kabudu/lascoria?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/kabudu/lascoria?style=flat-square" alt="GitHub stars">

- [Meta Betta](https://github.com/madazz01/meta-betta) - VS Code chat-panel companion for Muse Code that keeps a per-project memory folder so each session starts where the previous one left off; built during the Meta Global AI Developer Hackathon.<br>
  <img src="https://img.shields.io/github/last-commit/madazz01/meta-betta?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/madazz01/meta-betta?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/madazz01/meta-betta?style=flat-square" alt="GitHub stars">

- [muse-code-desktop](https://github.com/maceip/muse-code-desktop) - Native macOS desktop app for the Muse Code CLI with Safari integration, built as a Swift Xcode project.<br>
  <img src="https://img.shields.io/github/last-commit/maceip/muse-code-desktop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/maceip/muse-code-desktop?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/maceip/muse-code-desktop?style=flat-square" alt="GitHub stars">

- [Antares](https://github.com/Ald3b4r4n/antares) - Open-source VS Code and Antigravity editor interface for Muse Code that talks to the local `muse` binary over the official Muse Session Protocol (MSP), with streaming chat, tool cards, approvals, and permission modes.<br>
  <img src="https://img.shields.io/github/last-commit/Ald3b4r4n/antares?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Ald3b4r4n/antares?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Ald3b4r4n/antares?style=flat-square" alt="GitHub stars">

- [Manifest](https://github.com/shippopotamuslabs/manifest) - Desktop harness for Muse Code built with Rust and Iced: drives Muse sessions through the bundled muse-code-mcp server and renders each turn as a live stream, with approvals and questions presented as first-class UI. Independent project, unaffiliated with Meta.<br>
  <img src="https://img.shields.io/github/last-commit/shippopotamuslabs/manifest?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/shippopotamuslabs/manifest?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/shippopotamuslabs/manifest?style=flat-square" alt="GitHub stars">

- [magpie-muse-bridge](https://github.com/DylanLIiii/magpie-muse-bridge) - Magpie provider plugin that serves a Muse Code subscription through the real `muse` CLI instead of impersonating it: each turn runs one `muse exec --json` process with resumed sessions, and client tools reach Muse through a stdio MCP server, so Meta sees the CLI's own sign-in. Tested with muse 1.4.13 and magpie 0.1.1734.<br>
  <img src="https://img.shields.io/github/last-commit/DylanLIiii/magpie-muse-bridge?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/DylanLIiii/magpie-muse-bridge?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/DylanLIiii/magpie-muse-bridge?style=flat-square" alt="GitHub stars">

- [muse](https://github.com/ErOr-0/muse) - Wails v2 desktop coding-agent harness that drives a Muse Code subscription through the official `muse` CLI (`muse exec --json` with resumed sessions), with streaming tokens, tool-call cards, diff previews, and approve/deny prompts; it explicitly never reads, mints, or stores the CLI credential. Also supports any OpenAI-compatible endpoint via API key.<br>
  <img src="https://img.shields.io/github/last-commit/ErOr-0/muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/ErOr-0/muse?style=flat-square" alt="GitHub stars">
- [routeros-muse](https://github.com/tikoci/routeros-muse) - RouterOS network workspace and web UI that puts a Muse agent beside your network: chat with the agent, watch its tool calls against real routers, and test changes on disposable CHR twins before touching production devices. Started as a hackathon demo; now a preview owner tool.<br>
  <img src="https://img.shields.io/github/last-commit/tikoci/routeros-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/tikoci/routeros-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/tikoci/routeros-muse?style=flat-square" alt="GitHub stars">
- [Pohunek runtime plugin for Muse Code](https://github.com/pohunekd/plugin-muse-code) - Runtime plugin that lets the Pohunek agent runtime launch, track, resume, and attribute transcripts for Meta's Muse Code CLI, with detection rules, recorded terminal captures, and smoke tests verified against Muse Code 1.4.14; handlers live in the Pohunek core repository.<br>
  <img src="https://img.shields.io/github/last-commit/pohunekd/plugin-muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/pohunekd/plugin-muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/pohunekd/plugin-muse-code?style=flat-square" alt="GitHub stars">

- [Muse CLI GUI](https://github.com/yourbossdonpely/musecligui) - HTML GUI that drives Meta Muse Code through the official `muse` CLI: live-streamed agent runs, per-run permission controls, real skills, models, and usage from the CLI, and an OpenAI-compatible API so OpenCode or FreeBuff can drive the same subscription.<br>
  <img src="https://img.shields.io/github/last-commit/yourbossdonpely/musecligui?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/yourbossdonpely/musecligui?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/yourbossdonpely/musecligui?style=flat-square" alt="GitHub stars">

- [muse-gui-windows](https://github.com/EulogiaKoine/muse-gui-windows) - Local browser chat GUI for the Muse Code CLI on Windows: runs `muse` in WSL2 behind a Python-stdlib relay server and serves the chat UI to the Windows browser, with bundled KaTeX and no external CDN.<br>
  <img src="https://img.shields.io/github/last-commit/EulogiaKoine/muse-gui-windows?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/EulogiaKoine/muse-gui-windows?style=flat-square" alt="GitHub stars">

- [Vicuna plugin: Muse harness](https://github.com/anslwy/vicuna-plugin-muse) - Vicuna plugin that adds the Muse coding agent as a Work harness, driving `muse acp` over the Agent Client Protocol with a usage meter backed by `muse usage --json`.<br>
  <img src="https://img.shields.io/github/last-commit/anslwy/vicuna-plugin-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/anslwy/vicuna-plugin-muse?style=flat-square" alt="GitHub stars">

- [Muse Code Chat (Unofficial)](https://github.com/AnointingPaschal/muse-code-extension) - Unofficial VS Code chat panel for Muse Code that drives the installed `muse` CLI under the user's own `muse login`, with no connection to the Muse personal assistant at muse.ai.<br>
  <img src="https://img.shields.io/github/last-commit/AnointingPaschal/muse-code-extension?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/AnointingPaschal/muse-code-extension?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/AnointingPaschal/muse-code-extension?style=flat-square" alt="GitHub stars">

- [MuseCodeIcon](https://github.com/yourbossdonpely/musecodeicon) - Free, MIT-licensed desktop GUI for Meta's Muse Code CLI: agentic coding threads, approvals, inline diffs and usage meters in a Tauri window on Windows, macOS and Linux, driving the official `muse` CLI via `muse serve`, with scheduled prompts, skill routing, an MCP manager, review passes and rollback.<br>
  <img src="https://img.shields.io/github/last-commit/yourbossdonpely/musecodeicon?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/yourbossdonpely/musecodeicon?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/yourbossdonpely/musecodeicon?style=flat-square" alt="GitHub stars">

- [qq-muse-bridge](https://github.com/unable-byte/qq-muse-bridge) - QQ official-bot bridge that wakes a Muse Code session from QQ messages: a WebSocket gateway queues messages locally, hooks wake the session to reply, and a patrol script restarts the gateway on failure.<br>
  <img src="https://img.shields.io/github/last-commit/unable-byte/qq-muse-bridge?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/unable-byte/qq-muse-bridge?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/unable-byte/qq-muse-bridge?style=flat-square" alt="GitHub stars">

- [Muse-Code-Teams](https://github.com/zfzfg/Muse-code-Teams) - Desktop app (Tauri, Debian package) for launching, steering, and monitoring Muse agents: shows teams, agent activity, questions, and approvals, and exposes a local MCP server so clients like Claude Code can control individual agents or delegate a whole task to a Muse orchestrator. Requires the `muse` CLI on the same machine; interface in German.<br>
  <img src="https://img.shields.io/github/last-commit/zfzfg/Muse-code-Teams?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/zfzfg/Muse-code-Teams?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/zfzfg/Muse-code-Teams?style=flat-square" alt="GitHub stars">

- [hermes-acp-providers](https://github.com/Franzferdinan51/hermes-acp-providers) - Hermes Desktop plugin that manages Agent Client Protocol (ACP) coding-agent CLIs as Hermes model providers, generating and installing provider plugins that drive each CLI's own ACP entry point under its existing subscription login. Ships a Muse Code preset and example provider (`muse acp`, model `muse-ember-1.1`) alongside Gemini CLI, OpenCode, Grok, and Copilot CLI.<br>
  <img src="https://img.shields.io/github/last-commit/Franzferdinan51/hermes-acp-providers?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Franzferdinan51/hermes-acp-providers?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Franzferdinan51/hermes-acp-providers?style=flat-square" alt="GitHub stars">

## SDK & Muse Session Protocol

Libraries, protocol tooling, client examples, and integrations built on the [Muse Code SDK](https://github.com/meta-models/muse-code-sdk) or Muse Session Protocol (MSP).

- [MSP Concepts](https://meta-models.github.io/muse-code-sdk/next/guides/msp-concepts/) - Sessions, turns, items, approvals, and other core protocol concepts.
- [MSP Wire Guide](https://meta-models.github.io/muse-code-sdk/next/guides/msp-wire/) - Transport, framing, lifecycle, and wire-level behavior.
- [MSP Method Reference](https://meta-models.github.io/muse-code-sdk/next/generated/msp/methods/) - Generated reference for protocol methods and notifications.
- [TypeScript SDK Reference](https://meta-models.github.io/muse-code-sdk/next/generated/sdk/) - Generated API reference for `@muse-code/sdk`.
- [SDK Cookbook](https://meta-models.github.io/muse-code-sdk/next/cookbook/) - Executable recipes for common client and session workflows.
- [Mousagetes (m8s)](https://github.com/MTG-Thomas/Mousagetes) by [MTG-Thomas](https://github.com/MTG-Thomas) - Thin local supervisor for live Muse coding sessions over MSP (`muse serve`): owns one serve host behind a JSON-lines control API on a Unix socket; launches lanes, queues prompts, watches events, and tracks approvals and user-input blockers. Covers all 51 MSP schema methods, plus a claim/heartbeat/intent bus and a board-to-lane compiler with deterministic priority arbitration.<br>
  <img src="https://img.shields.io/github/last-commit/MTG-Thomas/Mousagetes?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/MTG-Thomas/Mousagetes?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/MTG-Thomas/Mousagetes?style=flat-square" alt="GitHub stars">

- [Muse Code issues from a headless MSP integration](https://github.com/relux-works/muse-issues) by [relux-works](https://github.com/relux-works) - Maintained field log of problems found while embedding `muse serve` as a headless, goal-driven backend: observed behavior per build, reproduction steps, what each issue blocks for a client, the workaround in use, and what would unblock it.<br>
  <img src="https://img.shields.io/github/last-commit/relux-works/muse-issues?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/relux-works/muse-issues?style=flat-square" alt="GitHub stars">

- [muse-spark-go](https://github.com/Obedience-Corp/muse-spark-go) - Go SDK for running the Muse coding agent from Go: streams responses, manages persistent conversations, and handles permission requests and cancellation through the installed `muse` binary and Muse Session Protocol (MSP); requires Go 1.24+.<br>
  <img src="https://img.shields.io/github/last-commit/Obedience-Corp/muse-spark-go?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Obedience-Corp/muse-spark-go?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Obedience-Corp/muse-spark-go?style=flat-square" alt="GitHub stars">

- [pi-muse-subscription](https://github.com/jkeskikangas/pi-muse-subscription) - Pi provider that runs Meta's Muse models (Muse Spark, Muse Wonder) inside pi through the Muse Code SDK and a local `muse serve` host, using the user's own Muse Code subscription as the authenticated model transport while pi keeps its own agent loop and tools.<br>
  <img src="https://img.shields.io/github/last-commit/jkeskikangas/pi-muse-subscription?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/jkeskikangas/pi-muse-subscription?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/jkeskikangas/pi-muse-subscription?style=flat-square" alt="GitHub stars">

- [pi-muse-code](https://github.com/zereight/pi-muse-code) - Pi extension that registers a `muse-code` provider through the official `@muse-code/sdk` over MSP against a persistent `muse serve` host, resuming the same Muse session when switching models mid-conversation instead of re-sending history. Uses the local `muse` CLI login, not the Muse OAuth API.<br>
  <img src="https://img.shields.io/github/last-commit/zereight/pi-muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/zereight/pi-muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/zereight/pi-muse-code?style=flat-square" alt="GitHub stars">

- [pi-muse-tether](https://github.com/kyraneth/pi-muse-tether) - Pi provider that runs a Muse Code subscription inside Pi through the official Muse client and `@muse-code/sdk`: Pi keeps its own prompt, skills, extensions, and tools while Muse becomes one more entry in `/model`, switchable mid-conversation, with no separate API key.<br>
  <img src="https://img.shields.io/github/last-commit/kyraneth/pi-muse-tether?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/kyraneth/pi-muse-tether?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/kyraneth/pi-muse-tether?style=flat-square" alt="GitHub stars">

- [pi-muse-usage](https://github.com/muswawir/pi-muse-usage) - Pi extension that shows the remaining Muse Code subscription quota live in the pi footer (5-hour window and weekly usage with reset timers), reusing the existing `meta` login from pi or the Muse CLI, with a `/muse-usage` command for a detailed view.<br>
  <img src="https://img.shields.io/github/last-commit/muswawir/pi-muse-usage?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/muswawir/pi-muse-usage?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/muswawir/pi-muse-usage?style=flat-square" alt="GitHub stars">

- [hermes-muse-code-exec](https://github.com/pstarkgit/hermes-muse-code-exec) - Hermes provider that bills Muse Spark usage to a Muse Code subscription by driving the attested `muse` CLI (`muse serve` MSP turns with a `muse exec --json` fallback) instead of calling the Model API directly.<br>
  <img src="https://img.shields.io/github/last-commit/pstarkgit/hermes-muse-code-exec?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/pstarkgit/hermes-muse-code-exec?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/pstarkgit/hermes-muse-code-exec?style=flat-square" alt="GitHub stars">

## Model Providers & Proxies

Adapters and local proxies that connect the Muse Code harness to alternative model providers. These tools may rely on unofficial compatibility surfaces, so review their security model and current Muse version support before use.

- [muse-shim](https://github.com/luckeyfaraday/muse-shim) - Dependency-free Python loopback proxy that lets Muse Code use Codex OAuth, the Claude Code CLI, OpenRouter, and OpenAI-compatible Responses APIs. Alternative models appear in Muse's built-in `/model` menu without modifying Muse itself.<br>
  <img src="https://img.shields.io/github/last-commit/luckeyfaraday/muse-shim?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/luckeyfaraday/muse-shim?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/luckeyfaraday/muse-shim?style=flat-square" alt="GitHub stars">

- [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI) - OpenAI/Gemini/Claude/Codex-compatible proxy that wraps multiple coding-agent subscriptions behind a unified endpoint: Antigravity, ChatGPT Codex, Claude Code, Grok Build, Muse Code, and Devin. Supports Muse Code accounts through Meta login and Meta Model API keys.<br>
  <img src="https://img.shields.io/github/last-commit/router-for-me/CLIProxyAPI?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/router-for-me/CLIProxyAPI?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/router-for-me/CLIProxyAPI?style=flat-square" alt="GitHub stars">

- [muse-9router-bridge](https://github.com/leekyoung9x/muse-9router-bridge) - Two stdlib-only Python sidecars that route a Muse Code subscription key through 9router (or any OpenAI-compatible gateway), repairing Meta's 403 client_attestation_denied gate and degraded tool calls in flight without patching 9router itself.<br>
  <img src="https://img.shields.io/github/last-commit/leekyoung9x/muse-9router-bridge?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/leekyoung9x/muse-9router-bridge?style=flat-square" alt="GitHub stars">

## Developer Tools

Utilities that improve day-to-day operation, visibility, portability, or safety when using Muse Code.

### Status & Observability

Status lines, session activity indicators, usage views, and other tools that make Muse Code's work visible.

- [herdr-muse](https://github.com/akshat12/herdr-muse) - Herdr integration that maps Muse lifecycle hooks to idle, working, blocked, and completed terminal-pane states. Includes crash recovery safeguards and does not let subagent events overwrite the lead session's status.<br>
  <img src="https://img.shields.io/github/last-commit/akshat12/herdr-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/akshat12/herdr-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/akshat12/herdr-muse?style=flat-square" alt="GitHub stars">

- [pinta-musecode](https://github.com/pinta-ai/pinta-musecode) - Adapter that forwards Meta Muse Code lifecycle hook events to an OTLP collector, with optional guard decisions that can cancel a live turn. Telemetry and blocking verified end to end against `muse 0.1.0-R708.1`; enforcement is off by default.<br>
  <img src="https://img.shields.io/github/last-commit/pinta-ai/pinta-musecode?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/pinta-ai/pinta-musecode?style=flat-square" alt="GitHub stars">

- [AI Usage Monitor](https://github.com/jig21nesh/usage-monitor-app) - macOS menu bar app that shows Muse Code subscription usage (5-hour and weekly windows, reset times and plan name) alongside Claude, Codex, Grok, Copilot, Cursor and OpenCode Go, reading the `muse login` credential and polling the usage endpoint at most every 15 minutes.<br>
  <img src="https://img.shields.io/github/last-commit/jig21nesh/usage-monitor-app?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/jig21nesh/usage-monitor-app?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/jig21nesh/usage-monitor-app?style=flat-square" alt="GitHub stars">

- [desktop-sense](https://github.com/angletech2026-arch/desktop-sense) - Local daemon (Windows, macOS in beta) that appends live screen context to each agent message: the active window, a 20-minute timeline, visible errors, and the latest screenshot path, with a diff-only scheme keeping follow-ups under ~200 tokens. Works with Muse Code, Claude Code, Codex CLI and Gemini CLI; includes an error radar that runs a background analysis with a fix suggestion and searches GitHub issues, Reddit and Stack Overflow on repeated errors.<br>
  <img src="https://img.shields.io/github/last-commit/angletech2026-arch/desktop-sense?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/angletech2026-arch/desktop-sense?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/angletech2026-arch/desktop-sense?style=flat-square" alt="GitHub stars">

- [meta-benchmark](https://github.com/danphillips-cloud/meta-benchmark) - Local latency benchmark for Muse Code that records every model call and shows model time, local overhead, and tokens for each run on a local results page: the gap between per-call wire time and total run time is the local overhead. Supports single runs on a Muse subscription and repeat compare modes across Muse and Claude Code configurations.<br>
  <img src="https://img.shields.io/github/last-commit/danphillips-cloud/meta-benchmark?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/danphillips-cloud/meta-benchmark?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/danphillips-cloud/meta-benchmark?style=flat-square" alt="GitHub stars">

- [context-tui](https://github.com/alfredzero/context-tui) - One-command visual `/usage` for Muse Code over `@muse-code/sdk`: shows context-window pressure, session totals, subscription windows, and everything the next prompt will inject (skills, hooks, plugins, MCP servers, preamble files).<br>
  <img src="https://img.shields.io/github/last-commit/alfredzero/context-tui?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/alfredzero/context-tui?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/alfredzero/context-tui?style=flat-square" alt="GitHub stars">

- [zoth-autobot](https://github.com/1nc0gn30/zoth-autobot) - Context-window governor that tails Muse Code session logs (`~/.local/share/muse/sessions/.../session.jsonl`) alongside Antigravity and Hermes, then decides when to use, evolve, or withhold a per-project bot; ships a local control surface with Prometheus metrics and a stdio MCP server, zero third-party dependencies.<br>
  <img src="https://img.shields.io/github/last-commit/1nc0gn30/zoth-autobot?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/1nc0gn30/zoth-autobot?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/1nc0gn30/zoth-autobot?style=flat-square" alt="GitHub stars">

### Session Management & Migration

Tools for finding, inspecting, organizing, and moving coding-agent sessions.

- [agent-cli-session](https://github.com/POSTTTT/agent-cli-session) - Local-only web app for browsing, searching, and analyzing Muse Code, Claude Code, Codex, Gemini CLI, OpenCode, Cursor, and Grok session logs across macOS, Linux, and Windows.<br>
  <img src="https://img.shields.io/github/last-commit/POSTTTT/agent-cli-session?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/POSTTTT/agent-cli-session?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/POSTTTT/agent-cli-session?style=flat-square" alt="GitHub stars">

- [session-migrate](https://github.com/xhluca/session-migrate) - CLI for inspecting and transferring native session transcripts across Muse Code and 17 other coding-agent formats while preserving resumability where the target supports it.<br>
  <img src="https://img.shields.io/github/last-commit/xhluca/session-migrate?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/xhluca/session-migrate?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/xhluca/session-migrate?style=flat-square" alt="GitHub stars">

- [aonia](https://github.com/HarjjotSinghh/aonia) - Named profiles for the Muse Code CLI: keep multiple logins on one machine, run two of them at once, and let a project pick which profile it uses.<br>
  <img src="https://img.shields.io/github/last-commit/HarjjotSinghh/aonia?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/HarjjotSinghh/aonia?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/HarjjotSinghh/aonia?style=flat-square" alt="GitHub stars">

- [Muse History Sidebar](https://github.com/Great-us/muse-history-sidebar) - Unofficial community VS Code extension for browsing and managing local Muse Code conversation history by workspace folder, with title and path search, paginated read-only previews, archive management, and recoverable removal; validated with Muse Code 1.4.14 on Windows x64.<br>
  <img src="https://img.shields.io/github/last-commit/Great-us/muse-history-sidebar?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Great-us/muse-history-sidebar?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Great-us/muse-history-sidebar?style=flat-square" alt="GitHub stars">

- [muse-bridge](https://github.com/clrke/muse-bridge) - HTTP + SSE server that drives Muse Code sessions per project: a client sends a message, the bridge runs a one-shot `muse exec --json` turn in that project's directory and streams back tool calls, subagent events, and the final reply, resuming each project under a stable session id. Loopback by default with token-gated LAN pairing for headsets; sessions run with actions pre-approved, so anything that can reach the bridge can run shell commands as the user.<br>
  <img src="https://img.shields.io/github/last-commit/clrke/muse-bridge?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/clrke/muse-bridge?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/clrke/muse-bridge?style=flat-square" alt="GitHub stars">

### Sandboxing & Security

Sandbox runners, permission and policy tools, audit utilities, and secure deployment patterns for agent-generated code and tool calls.

- [Muse Code Sandbox Kit](https://github.com/shelajev/muse-code-sbx-kit) - Docker Sandbox kit for running the official Muse binary in an isolated environment with a restricted network policy and persistent credentials and sessions.<br>
  <img src="https://img.shields.io/github/last-commit/shelajev/muse-code-sbx-kit?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/shelajev/muse-code-sbx-kit?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/shelajev/muse-code-sbx-kit?style=flat-square" alt="GitHub stars">

- [muse-ledger](https://github.com/curfew-marathon/muse-ledger) - Checks Muse Code session logs against a least-privilege policy and seals a signed, replayable proof bundle (hash chain plus Ed25519 signature) that anyone can verify offline; can also record a live session through `@muse-code/sdk` with the policy enforced on approvals as they arrive.<br>
  <img src="https://img.shields.io/github/last-commit/curfew-marathon/muse-ledger?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/curfew-marathon/muse-ledger?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/curfew-marathon/muse-ledger?style=flat-square" alt="GitHub stars">

### Packaging & Distribution

Distribution packages and installers that make Muse Code available on more platforms.

- [muse-code](https://github.com/Twilight0/muse-code) - Meta's Muse Code agent packaging for Arch Linux (AUR) and Android (Termux ARM64), with session management and legacy CPU support.<br>
  <img src="https://img.shields.io/github/last-commit/Twilight0/muse-code?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Twilight0/muse-code?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Twilight0/muse-code?style=flat-square" alt="GitHub stars">

- [termux-repo](https://github.com/Twilight0/termux-repo) - Custom Termux APT repository packaging muse-code alongside other CLI tools (wrangler, opencode, antigravity-cli, oh-my-pi).<br>
  <img src="https://img.shields.io/github/last-commit/Twilight0/termux-repo?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/Twilight0/termux-repo?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/Twilight0/termux-repo?style=flat-square" alt="GitHub stars">

- [muse-code-linux](https://github.com/NullAITech/muse-code-linux) - Build script that packages Meta's official Muse Code CLI binary into a single-file Linux AppImage: it downloads `muse-x86-linux` from Meta's own release channel at build time, verifies the sha256 against Meta's manifest, and assembles an AppDir with a `.desktop` entry and icon. Ships no Meta binaries; unofficial community packaging, not affiliated with Meta.<br>
  <img src="https://img.shields.io/github/last-commit/NullAITech/muse-code-linux?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/NullAITech/muse-code-linux?style=flat-square" alt="GitHub stars">

- [muse-code-flake](https://github.com/ilqqy/muse-code-flake) - Nix flake packaging Meta's Muse Code CLI (`muse`) for NixOS on x86_64-linux and aarch64-linux: the proprietary binary is downloaded from Meta's servers at build time, pinned by hash in `sources.json`, kept current by an auto-update workflow, and sandboxed with bubblewrap. Unofficial; the repository contains no Meta code.<br>
  <img src="https://img.shields.io/github/last-commit/ilqqy/muse-code-flake?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/ilqqy/muse-code-flake?style=flat-square" alt="GitHub stars">

### Network & Connectivity

Proxy and network-rule helpers for reaching Meta Muse endpoints where direct access is unavailable or unreliable.

- [metamuse-rules](https://github.com/kkykkky/metamuse-rules) - Auto-maintained Surge domain and IP rule sets for Meta Muse endpoints (`*.meta.ai`, `ai.meta.com`, `*.llama.com`) covering Muse Spark, the Model API, and Muse Code, for routing them through a proxy. Updated daily by a scheduled task.<br>
  <img src="https://img.shields.io/github/last-commit/kkykkky/metamuse-rules?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/kkykkky/metamuse-rules?style=flat-square" alt="GitHub stars">

## Guides, Tutorials & Examples

High-quality walkthroughs, reference projects, videos, articles, and starter kits. Prefer material that teaches a durable technique rather than merely announcing Muse Code.

- [Agent Command Atlas](https://github.com/kishormorol/agent-command-atlas) - Searchable, source-linked reference for commands, flags, shortcuts, permissions, skills, and sessions across Muse Code and five other coding agents. Each entry records its official source and verification state.<br>
  <img src="https://img.shields.io/github/last-commit/kishormorol/agent-command-atlas?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/kishormorol/agent-command-atlas?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/kishormorol/agent-command-atlas?style=flat-square" alt="GitHub stars">

- [musecodes.io](https://musecodes.io/) - Unofficial multilingual reference site covering installation, core concepts, pricing, comparisons, cookbook recipes, articles, and release changes. Important details such as pricing and data policies should be checked against Meta's official documentation.

- [Meta Model API Cookbook: Muse Code](https://github.com/dadaccai/meta-model-cookbook/tree/main/04_muse_code) - Ten end-to-end recipes for auditable sessions, deterministic replay, staged approvals, contained execution, immutable guardrails, subagent fan-out, goal tracking, bundled skills, scheduled work, and side chats.<br>
  <img src="https://img.shields.io/github/last-commit/dadaccai/meta-model-cookbook?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/dadaccai/meta-model-cookbook?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/dadaccai/meta-model-cookbook?style=flat-square" alt="GitHub stars">

- [Muse Code Tutorial: Build with Meta's Terminal Coding Agent](https://medium.com/@adityasavaliya/meta-muse-code-tutorial-build-with-metas-terminal-coding-agent-and-openai-compatible-model-api-cb8bf5e124f5) - Practical developer guide: install and authenticate Muse Code, run a repository-level feature with tests, multi-agent execution, sandbox and approval model, call Muse Spark from Python via the OpenAI-compatible Meta Model API, and the Oracle Marketplace access path.

- [Coding Workers (Hermes + 9Router)](https://github.com/leekyoung9x/coding-workers-docs) - Community documentation for a Discord-driven orchestrator that fans work out to dedicated coding-agent CLIs, including the Muse Code CLI via `muse-shim` on 9Router/OpenRouter, with per-agent skills and MCP tool sets. Written in Vietnamese.<br>
  <img src="https://img.shields.io/github/last-commit/leekyoung9x/coding-workers-docs?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/leekyoung9x/coding-workers-docs?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/leekyoung9x/coding-workers-docs?style=flat-square" alt="GitHub stars">

- [Legal Agent Workshop](https://github.com/meta-models/legal-agent-workshop) - Official Meta workshop for building a trustworthy legal agent with Muse Code: two working sessions that first build the agentic loop in plain Python, then add a verification layer with checklist checks, refusal and escalation handling, and attorney sign-off, plus a live Agent Console UI.<br>
  <img src="https://img.shields.io/github/last-commit/meta-models/legal-agent-workshop?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/meta-models/legal-agent-workshop?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/meta-models/legal-agent-workshop?style=flat-square" alt="GitHub stars">

- [Build 3D models with Muse Code](https://dev.meta.ai/resources/blog/build-3d-models-with-muse-code) - Official Meta blog post on Muse Code's built-in 3D model generation: text or image prompts become textured GLB meshes for games, 3D printing, or scene visualization, within the subscription allowance.

- [Everything Muse](https://github.com/iamaanahmad/everything-muse) - Source-backed community guide to Muse and the tools around it, including Muse Code CLI setup, the Meta Model API, connectors and MCP servers, the Chrome extension, and the Personal Agent Protocol (Poppy), with copy-paste prompts and code examples.<br>
  <img src="https://img.shields.io/github/last-commit/iamaanahmad/everything-muse?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/license/iamaanahmad/everything-muse?style=flat-square" alt="License"> <img src="https://img.shields.io/github/stars/iamaanahmad/everything-muse?style=flat-square" alt="GitHub stars">

- [Muse Ember for code review: more bugs found at a lower cost](https://kodus.io/en/muse-ember-code-review/) - Kodus benchmarked Muse Ember 1.1 (the high-volume subagent model available in Muse Code) on 30 real PRs with 245 confirmed bugs: it ranked third of 16 models by F2, found 103 bugs in Balanced mode at $0.064 per review ($0.019 per bug found), with 56.3% comment precision as the main limitation.

- [vulcanbench-muse-ember11-traces](https://github.com/morganlinton/vulcanbench-muse-ember11-traces) - Redacted Muse Code session traces from 115 runs of Muse Ember 1.1 on VulcanBench Frontier v4 (23 hard coding tasks, five effort levels): per-call tokens and timing, tool calls, and session outcomes without task content, with canary markers asking that the data stay out of training corpora.<br>
  <img src="https://img.shields.io/github/last-commit/morganlinton/vulcanbench-muse-ember11-traces?style=flat-square" alt="Last commit"> <img src="https://img.shields.io/github/stars/morganlinton/vulcanbench-muse-ember11-traces?style=flat-square" alt="GitHub stars">

## Contributing

Pull requests are welcome. A good addition should be directly useful to Muse Code users, publicly accessible, clearly documented, and placed in the most specific category that fits.

Please use this format:

```markdown
- [Project Name](https://example.com) - A concise, factual description that explains what makes the resource useful for Muse Code.
```

For GitHub projects, compact stars, last-commit, or license badges may be added when they help readers judge maturity and maintenance. Avoid decorative badges and manually maintained counts.

Before submitting, check that the link works, the project is not already listed, and the description does not read like marketing copy.

## License

[MIT](LICENSE)
