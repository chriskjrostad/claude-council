# Claude Council — AI Development Operating System

A framework for running multiple AI models as a coordinated development team. Built by a solo founder who ships production software with zero human engineers.

> **Never used a terminal before?** Skip this README and start with [ONBOARDING.md](ONBOARDING.md) — it walks you through everything from scratch.
>
> **Know your way around a terminal but new to AI dev tools?** Go to [START_HERE.md](START_HERE.md) — paste one prompt into Claude and it sets everything up.

## What This Is

Most people use AI as a chat window. This is an operating system.

One AI writes code. Four others review it before it ships. A dispatcher session coordinates up to 6 concurrent coding sessions. A shared memory system means no session ever starts cold.

The result: a solo developer shipping production SaaS with the quality controls of a team — code review, security audits, architectural oversight, and edge case detection — all running in parallel, all automated.

## The Architecture

```
┌─────────────────────────────────────────────────┐
│                   YOU (Product Owner)            │
│         Decisions, priorities, domain knowledge  │
└─────────────┬───────────────────────────────────┘
              │
┌─────────────▼───────────────────────────────────┐
│              DISPATCHER SESSION                  │
│     Coordinates sessions, prevents collisions,   │
│     manages deploys, grinds through polish       │
└─────────────┬───────────────────────────────────┘
              │
    ┌─────────┼─────────┬─────────┐
    ▼         ▼         ▼         ▼
┌────────┐┌────────┐┌────────┐┌────────┐
│Session 1││Session 2││Session 3││Session 4│  (up to 6)
│Feature A││Bug Fix  ││Feature B││Polish   │
└────┬────┘└────┬────┘└────┬────┘└────┬────┘
     │          │          │          │
     └──────────┴──────────┴──────────┘
                    │
        ┌───────────▼───────────────┐
        │    COD REVIEW GATE        │
        │  (before any deploy)      │
        │                           │
        │  Gemini → Architect       │
        │  Gemini → Skeptic         │
        │  Gemini → UX Lead         │
        │  Codex  → Code Reviewer   │
        │  Ollama → Edge Cases      │
        │  (optional: Grok, etc.)   │
        └───────────┬───────────────┘
                    │
                    ▼
              ┌──────────┐
              │  DEPLOY   │
              └──────────┘
```

## Quick Start

### 1. Install the AI CLIs

```bash
# Claude Code (lead developer)
npm i -g @anthropic-ai/claude-code@latest

# Gemini CLI (architect + skeptic + UX reviewer)
npm i -g @anthropic-ai/gemini-cli

# Codex CLI (code quality reviewer)
# Requires ChatGPT Plus subscription
npm i -g @openai/codex

# Ollama (local edge case hunter — free, private)
# Install from https://ollama.ai then:
ollama pull qwen3:8b
```

### 2. Copy the template files into your repo

```bash
cp ONBOARDING.md your-project/ONBOARDING.md
cp START_HERE.md your-project/START_HERE.md
cp CLAUDE.md your-project/CLAUDE.md
cp AGENTS.md your-project/AGENTS.md
cp GEMINI.md your-project/GEMINI.md
cp OLLAMA.md your-project/OLLAMA.md
cp TASKBOARD.md your-project/TASKBOARD.md
mkdir -p your-project/scripts your-project/docs
cp scripts/cod-review.sh your-project/scripts/cod-review.sh
cp scripts/setup-council.sh your-project/scripts/setup-council.sh
cp sample-proposal.txt your-project/sample-proposal.txt
cp docs/ACTIVE_SESSIONS.md your-project/docs/ACTIVE_SESSIONS.md
```

### 3. Customize CLAUDE.md

Replace the placeholder sections with your project's details:
- Project name and description
- Tech stack
- Module routing table (what docs to read for what area)
- Critical pitfalls specific to your codebase
- Deploy workflow

### 4. Set up your memory directory

```bash
mkdir -p memory
printf '# Project Memory\n\nAdd lessons, feedback, and project context here.\n' > memory/MEMORY.md
```

### 5. Run your first COD review

A `sample-proposal.txt` ships with the template so you can see the whole council fire on day one:

```bash
bash scripts/cod-review.sh "$(cat sample-proposal.txt)"
```

You'll get a timestamped report in `cod-reviews/` with each reviewer's verdict. After that, swap in your own proposals.

## The Files

| File | Purpose |
|------|---------|
| `ONBOARDING.md` | Total-beginner lifeline. For people who've never used a terminal/git, are on Windows, or don't have a project yet. Opt-in — linked from START_HERE. |
| `START_HERE.md` | 15-minute guided setup via a paste-into-Claude prompt. The normal front door. |
| `CLAUDE.md` | Instructions for Claude (lead developer). Behavioral rules, project context, deploy workflow. |
| `AGENTS.md` | Instructions for Codex (code quality reviewer). Bug patterns, security checklist. |
| `GEMINI.md` | Instructions for Gemini (architecture reviewer). Performance, user impact, feature freeze enforcement. |
| `OLLAMA.md` | Instructions for Ollama (edge case hunter). Lightweight, focused on what the others miss. |
| `TASKBOARD.md` | Kanban board: INBOX → NEXT → NOW (capped at 2). Dispatcher triages. |
| `docs/ACTIVE_SESSIONS.md` | Live session ledger. Who's editing what right now. Prevents merge collisions. |
| `scripts/cod-review.sh` | Runs all reviewers in parallel, saves timestamped report. |
| `scripts/setup-council.sh` | Health check + personalization. Verifies which AI CLIs are installed and configures your profile. Run this first. |
| `sample-proposal.txt` | A ready-made proposal so your very first COD review has something real to chew on. |
| `memory/MEMORY.md` | Persistent knowledge base index. Lessons learned, project state, contacts. |

## Key Concepts

### The Council of Developers (COD)

Before any feature ships, it goes through the council. Each reviewer has a specific lane:

- **Architect** (Gemini): Does this belong here? Will it scale? Is the data model right?
- **Skeptic** (Gemini): Do we even need this? Is the scope creeping? Can we solve it simpler?
- **UX Lead** (Gemini): Will real users understand this? Does it work on mobile?
- **Code Reviewer** (Codex): Any bugs? Security holes? Test coverage gaps?
- **Edge Case Hunter** (Ollama): What breaks when the input is weird, empty, or malicious?

Rule: 2 of 3 must approve. Any single reviewer flagging a critical concern (security, data loss, outage risk) blocks the deploy.

### The Dispatcher Protocol

When you're running multiple Claude sessions on the same repo:

1. One session runs as "the dispatcher" — it coordinates, doesn't code
2. Every session registers in `docs/ACTIVE_SESSIONS.md` with its hot files
3. Before deploying, sessions mark `DEPLOYING` in the ledger
4. The dispatcher watches for collisions and flags them
5. After work is done, the dispatcher picks up polish tasks automatically

Keyword triggers:
- **"dispatcher protocol"** → enter dispatcher mode
- **"sitrep"** → run a full status check (git state, active sessions, taskboard, deploys in flight)

### The Memory System

Markdown files in `memory/` that persist across sessions:

- `feedback_*.md` — rules from past mistakes ("never guess platform requirements")
- `project_*.md` — ongoing work context ("Crown Compliance partnership status")
- `reference_*.md` — pointers to external systems ("API keys are in .env.local")
- `user_*.md` — who you're building for ("the founder knows the domain — don't second-guess their calls")
- `lessons.md` — cross-cutting gotchas accumulated over time

Every new session reads `MEMORY.md` first and inherits the accumulated knowledge.

### Task Slicing Workflow

```
INBOX (raw captures, bug reports, feature ideas)
  → Dispatcher triages
NEXT (sequenced, sized, tagged UF/COD)
  → Dispatcher pulls when capacity opens
NOW (max 2 active tasks)
  → Build → COD review → Deploy → Smoke test → Done
DONE (auto-archived by script)
```

Flags:
- **UF** = user-facing (requires behavioral verification / Playwright test)
- **COD** = COD gate required before deploy

## Customization

### Don't need all the models?

Start with just Claude + one reviewer. The system works with 2 models. Add more as you grow.

### Different tech stack?

The templates are stack-agnostic. Replace the pitfalls, module routing, and deploy commands with your own. The review process and coordination protocol work for any codebase.

### Solo vs team?

Solo: you're the product owner, AI does everything else.
Small team: each human gets their own Claude session, dispatcher coordinates all of them.

## Rules That Earned Their Place

Every rule in these templates exists because someone (usually the founder) got burned without it:

- **Never `git add .`** — another session's staged files get swept into your commit
- **Never guess platform requirements** — a wrong guess about Google Play cost 2+ weeks
- **Never fabricate URLs** — a made-up link was once sent to a prospect
- **COD before deploy on anything user-facing** — a duplicate function declaration killed a login page
- **Verify before asserting absence** — "it doesn't exist" from a grep was wrong twice in one day
- **Weekend deploy freeze** — shipping 6 branches on a Friday night is how you spend Saturday debugging

## What It Costs

See [START_HERE.md](START_HERE.md) for the full breakdown with real usage data. The short version:

| Setup | Monthly Cost | What You Get |
|-------|-------------|--------------|
| Starter | $20/mo | Claude Pro + Ollama (free) + Gemini (free) = 4 reviewers |
| Full | $40/mo | Add ChatGPT Plus for Codex = 5 reviewers |
| Power | $120-170/mo | Claude Max + all models + heavy API usage |

## Credits

Built by [Chris Kjorstad](https://www.linkedin.com/in/chriskjorstad/) while building [DispatchDeck](https://dispatchdeck.app) — fleet management software for small trucking companies.

Inspired by [Garry Tan's gstack/gbrain](https://github.com/garrytan/gstack).

## License

MIT — use it, modify it, build on it. See [LICENSE](LICENSE).