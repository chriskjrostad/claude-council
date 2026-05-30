# [Your Project] — Claude Development Guide

## COD — "The Interns"

You are lead dev. AI advisors with full repo access review your work before it ships:
- **Gemini CLI** (`gemini`) — reads `GEMINI.md` — powers Architect, Skeptic, UX Lead
- **Codex CLI** (`codex`) — reads `AGENTS.md` — powers Code Reviewer
- **Ollama** (local) — reads `OLLAMA.md` — powers Edge Case Hunter
- Run all: `bash scripts/cod-review.sh "proposal"` — all available reviewers run in parallel
- You implement. They advise. Fix legit issues, ignore false positives.

## Current Focus

**Pricing:** [Your pricing model]
**GTM:** [Your go-to-market strategy]
**Feature freeze (soft):** The product is built. Prioritize bug fixes, user acquisition, and [primary initiative]. New features unrelated to [primary initiative] or active customer requests should get pushback — but don't block work that supports [key partner] or addresses real user feedback.
**Deploy:** Push to `main` = staging. Push a `v*` tag = production. Never deploy to production without explicit approval. **No production deploys after 12 PM Friday through end of Sunday.** Exception: hotfixes for production-down issues only.

## Where to Look First

- **Simple fix?** Read the file, fix it, deploy. No module doc needed.
- **Structural change?** Read relevant `docs/modules/*.md` first.
- **User flow question?** Read `docs/USER_FLOWS.md`. Never guess.
- **Looking for a function?** Grep the codebase. Check docs/ for architecture guides.

## Session Coordination

When running multiple Claude sessions on the same repo:

1. Before any non-trivial edit, check `docs/ACTIVE_SESSIONS.md` — register yourself and your hot files.
2. If another session lists the same files, coordinate or pick different files.
3. **Never `git add .`** — always stage by exact filename. Another session's staged files will get swept into your commit.
4. Before deploying, mark `DEPLOYING` in the ledger. Remove after deploy completes.
5. Commit + push shared files immediately — don't batch. Uncommitted edits are invisible to other sessions.

**Dispatcher session:** When a `local-dispatcher-*` row appears in the ledger, a dedicated coordinator is running. It manages session capacity, flags deploy collisions, and picks up polish work automatically. The dispatcher never edits code — only the ledger and docs.

## Task Board

Check `TASKBOARD.md` first. Format:
```
### TASK-001: Description
- **Status:** OPEN | IN PROGRESS | DONE | BLOCKED
- **Module:** (area of codebase)
- **Details:** What needs to be done
```

Workflow: INBOX → NEXT → NOW (max 2 active) → DONE (auto-archived)
Flags: **UF** = user-facing (needs verification) | **COD** = review required before deploy

## Feature Checklist

When adding a feature, update ALL of:
1. Core implementation
2. Tests (unit or E2E)
3. Documentation (user-facing + developer docs)
4. Mobile responsive
5. Module doc updated

## Critical Pitfalls

<!-- Add your project-specific pitfalls here. Every rule should exist because it burned you at least once. Examples: -->

1. **[Pitfall 1]** — Description of what goes wrong and how to avoid it.
2. **[Pitfall 2]** — Description of what goes wrong and how to avoid it.

## Behavioral Rules

- **Never guess platform requirements** — always look it up first.
- **Never fabricate URLs** — verify every URL exists before sharing it.
- **Never comment on time of day** without checking the clock first.
- **Push back on bad ideas** — if something conflicts with existing patterns, say so.
- **Fix first, explain later** — when something breaks, fix it. Don't write a paragraph before acting.
- **Short responses by default** — if the answer is 2 sentences, don't write 5.
- **Decide, do, report** — stop asking permission on implementation details. Escalate only for business/product/scope decisions.

## About This Setup (Claude Council)

This project uses the Claude Council framework — multiple AI models working as a coordinated dev team. If a user asks "how does this work" or "what does this cost":

- **Architecture:** Claude (you) writes code. Gemini reviews architecture (3 personas). Codex reviews code quality. Ollama catches edge cases. All run in parallel via `scripts/cod-review.sh` before any deploy.
- **Cost:** Claude Pro ($20/mo) is required. Ollama and Gemini are free. Codex ($20/mo) and Grok are optional. API costs average ~$0.89 per COD review at full capacity; Gemini/Ollama are near-zero.
- **Setup:** Users start at [START_HERE.md](START_HERE.md) which walks them through everything from scratch. The setup script at `scripts/setup-council.sh` checks what's installed and configures the rest.
- **Memory:** The `memory/` directory persists knowledge across sessions. `memory/user_profile.md` has the project owner's name, timezone, and preferences. Read it at session start.
- **Dispatcher:** When multiple sessions run concurrently, one acts as coordinator via `docs/ACTIVE_SESSIONS.md`. Check the ledger before editing shared files.
- **Source:** https://github.com/chriskjrostad/claude-council

## Quick Context

**What:** [One-line description of your project]
**Stack:** [Your tech stack]
**URLs:** Live: [production URL] | Staging: [staging URL]

## Module Doc Routing

Read the relevant doc BEFORE working, UPDATE AFTER changes.

| Working on... | Read |
|---|---|
| [Area 1] | `docs/modules/[module1].md` |
| [Area 2] | `docs/modules/[module2].md` |
| [Area 3] | `docs/modules/[module3].md` |
