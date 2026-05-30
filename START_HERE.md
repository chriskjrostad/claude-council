# Start Here — Zero to AI Dev Team in 15 Minutes

No experience required. No tools needed yet. Just a browser.

> **Never used a terminal or git, on Windows, or don't have a project yet?**
> Read [ONBOARDING.md](ONBOARDING.md) first — it's the slower, gentler lifeline
> that assumes nothing. You can always come back here afterward.

---

## Step 1: Go to [claude.ai](https://claude.ai)

Create a free account if you don't have one. Open a new conversation.

## Step 2: Paste this prompt

Copy and paste this entire block into Claude. It will walk you through everything.

---

```
I want to set up the "Claude Council" — a system where multiple AI models work as my development team. One AI writes code, others review it before it ships, and they all share a memory system so no session starts from scratch.

I'm starting from zero. Walk me through setting everything up, step by step. Don't assume I know anything about terminals, npm, or AI tools.

Start by asking me:
1. What operating system am I on? (Windows, Mac, or Linux)
2. What am I building? (app, website, SaaS, script, etc.)
3. Do I have any of these installed already? (Node.js, Claude Code, Gemini CLI, Ollama)

Then help me install what I need, in this order:
1. Node.js (if I don't have it)
2. Claude Code — this is the lead developer AI that writes code from my terminal
3. Ollama — a free, local AI that runs on my machine for edge case detection
4. Gemini CLI — Google's AI that reviews architecture and user experience (optional but recommended)

After everything is installed, help me:
1. Clone the Claude Council template from GitHub: https://github.com/chriskjrostad/claude-council
2. Run the setup script: bash scripts/setup-council.sh
3. It will ask my name and project details — this personalizes the whole system
4. Run my first Council of Developers review to prove it works, using the
   included sample: bash scripts/cod-review.sh "$(cat sample-proposal.txt)"

Explain each step like I've never used a terminal before. Show me exactly what to type and what I should see. If something fails, help me fix it before moving on.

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
