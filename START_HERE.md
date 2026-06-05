# Start Here — Zero to AI Dev Team in 15 Minutes

No experience required. Just a browser and $20/month.

---

## The only 3 steps:

### 1. Sign up for Claude Pro ($20/month)
Go to **[claude.ai](https://claude.ai)** → Create account → Upgrade to Pro.

### 2. Open a new chat and paste this ONE message:

```
I want to set up the Claude Council — multiple AI models working as my dev team. Help me install Claude Code on my computer and set everything up from this GitHub repo: https://github.com/chriskjrostad/claude-council

I might not have Node.js, git, or anything installed yet. Don't tell me to figure it out — walk me through every single step. Ask me what operating system I'm on first. Install everything for me. If something fails, fix it before moving on. Treat me like I've never opened a terminal before.
```

### 3. Follow along.
Claude will ask you a few questions, then install everything for you. Takes about 15 minutes. When it's done, you'll have an AI dev team reviewing your code.

---

That's it. Claude handles the rest.

> **Still nervous?** Read [ONBOARDING.md](ONBOARDING.md) — it's a step-by-step guide that explains what a terminal is, what Node.js is, and why you're installing things. You don't need it, but it's there if you want it.

The end goal: I type one command and 4-5 different AI models review my code in parallel, each looking for different problems, and give me a report before I ship anything.
```

---

## Step 3: Follow along

Claude will ask you questions and give you commands to type. Just follow along. The whole setup takes about 15 minutes.

## What you'll have when you're done

- **Claude Code** running in your terminal as your lead developer
- **A Council of Developers** — multiple AI models reviewing every change before it ships
- **A shared memory system** — every session knows your name, your project, and your preferences
- **A task board** — organize what to build next
- **A session ledger** — coordinate multiple AI sessions without merge conflicts

## What if I get stuck?

Paste this into Claude:

```
I'm setting up Claude Council and I'm stuck. Here's what happened: [describe the error or where you got confused]. Help me fix it and continue the setup.
```

## When do I need to pay?

**You can install everything for free.** Node.js, Ollama, Gemini CLI, and GBrain are all free. You can clone this repo, run the setup script, and configure everything without spending a dollar.

**You need a subscription the moment you run Claude Code.** Claude Code (the terminal AI that writes your code) requires at least a **Claude Pro plan ($20/mo)**. The free Claude account only gives you web chat — no terminal access. You can sign up at [claude.ai/upgrade](https://claude.ai/upgrade).

Here's the full breakdown:

| Tool | Cost | When you pay |
|------|------|-------------|
| **Claude Code** | $20/mo (Pro) or $100/mo (Max 5x) | First time you run `claude` in terminal |
| **Ollama** | Free forever | Never — runs locally on your machine |
| **Gemini CLI** | Free | Never — uses your Google account |
| **Codex CLI** | $20/mo (ChatGPT Plus) | Optional — only if you want a 2nd code reviewer |
| **GBrain** | Free | Never — open source, runs locally |

**Minimum to get started:** Claude Pro ($20/mo) + Ollama (free) + Gemini (free) = a 4-reviewer council for $20/mo.

**Full setup:** Add ChatGPT Plus ($20/mo) for Codex = 5 reviewers for $40/mo total.

### What about COD review costs?

Every time you run a COD review, the AI models consume tokens. Here's what it actually costs based on real usage data from 298 reviews over 12 days:

| Model | Role | Cost per review | Monthly (30 reviews) | Monthly (100 reviews) |
|-------|------|----------------|---------------------|----------------------|
| **Gemini 2.5 Flash** | Architect + Skeptic + UX Lead (3 personas) | ~$0.002 | ~$0.07 | ~$0.25 |
| **Ollama** | Edge Case Hunter | $0.00 | $0.00 | $0.00 |
| **Codex** (ChatGPT Plus) | Code Reviewer | ~$0.72 | ~$21.60 | ~$72.00 |
| **Grok-4.3** (optional) | Independent Code Reviewer | ~$0.16 | ~$4.80 | ~$16.00 |
| **Total per review** | | **~$0.89** | | |

**The reality:** Gemini and Ollama are basically free per review. Codex is the expensive one because it runs on ChatGPT Pro (which is a flat $20/mo subscription, not per-token — so if you're already paying for ChatGPT Plus, the marginal cost is $0). Grok is moderate at ~$0.16/review.

**Realistic monthly costs by usage level:**

| Usage Level | Description | Subscriptions | API/Token Costs | Total |
|------------|-------------|---------------|-----------------|-------|
| **Casual** | 2-3 reviews/week, solo project | Claude Pro $20 | ~$1-2 Gemini | **~$22/mo** |
| **Active** | Daily reviews, shipping features | Claude Pro $20 | ~$5 Gemini + Grok | **~$25/mo** |
| **Heavy** | Multiple reviews/day, 6 sessions | Claude Pro $20 + ChatGPT Plus $20 | ~$15 Grok | **~$55/mo** |
| **Power user** | 10+ reviews/day, team of AIs | Claude Max $100 + ChatGPT Plus $20 | ~$50 Grok | **~$170/mo** |

The founder who built this system runs at the "power user" level (~25 reviews/day across 6 concurrent sessions) and spends roughly **$265/month on API costs** on top of subscriptions. Most users will be in the $22-55/mo range.

**Start cheap:** Claude Pro ($20) + Ollama (free) + Gemini (free) gives you a 4-reviewer council for $20/mo with near-zero API costs. Add Codex and Grok later if you want more coverage.

**Pro tip:** If you maintain an open source project, apply for [Claude for Open Source](https://claude.ai/open-source) — 6 months of Claude Max 20x ($200/mo value) completely free.

---

Built by [Chris Kjorstad](https://www.linkedin.com/in/chriskjorstad/) — solo founder of [DispatchDeck](https://dispatchdeck.app), built entirely with this system.
