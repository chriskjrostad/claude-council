# Never used a terminal, git, or AI tools? Start here.

Welcome. If you've never opened a terminal, don't know what "git" is, or don't
even have a project yet — you're in exactly the right place. You do **not** need
to learn any of that first.

The whole idea of Claude Council is that the AI does the heavy lifting. Your job
is just to get it running, and then *ask*. This takes about 20 minutes. Go slow.
Nothing here can break your computer.

> Already comfortable in a terminal and have a repo? Skip this — go straight to
> [START_HERE.md](START_HERE.md).

---

## Step 1 — Get a terminal you can run commands in

**Mac or Linux:** you already have one. Open the app called **Terminal**.

**Windows:** this is the single thing you must install first. The commands in this
project run in a shell called **Bash**, which Windows doesn't include by default.
Double-clicking a `.sh` file will *not* work, and that trips up almost everyone.
The easy fix:

1. Install **Git for Windows** from <https://git-scm.com/download/win> — this
   gives you both the Bash shell *and* git itself, in one step.
2. Open the app called **Git Bash** from your Start menu.
3. Run **every** command in this project inside Git Bash — not PowerShell, not
   Command Prompt.

(When you see `bash scripts/something.sh`, that means: type exactly that, inside
your terminal, and press Enter.)

## Step 2 — Install the two basic tools

You need **Node.js** and **git**. (If you did Step 1 on Windows, git is already
done.)

- **Node.js** — download the **LTS** version from <https://nodejs.org> and run the
  installer with the default options.
- **git** — Mac: the first time you type `git`, the system offers to install it;
  or get it from <https://git-scm.com>. Windows: already installed in Step 1.

We are **not** going to teach you how to *use* git — you won't need to. We just
need it present, because the council uses it behind the scenes. If you ever get
curious, GitHub's own short guide is the friendliest one out there:
<https://docs.github.com/en/get-started/getting-started-with-git>

## Step 3 — Install the AI tools (the council members)

Claude is required. The rest are optional but make the council stronger, and most
are free. In your terminal:

```bash
npm install -g @anthropic-ai/claude-code      # Claude — the lead developer (required)
npm install -g @google/gemini-cli             # Gemini — architecture & UX reviewer (free, recommended)
npm install -g @openai/codex                  # Codex — code-quality reviewer (optional)
```

And **Ollama**, a free reviewer that runs entirely on your own machine — no account,
no API key: download from <https://ollama.ai>, then run `ollama pull qwen3:8b`.

**Signing in:** the first time you run `claude`, `gemini`, or `codex`, each one
opens your web browser and asks you to sign in. That's expected — sign in, return
to the terminal, and you're set. Ollama needs no sign-in.

## Step 4 — "But I don't have a project yet"

That's completely fine — and honestly the best part. The council attaches to *any*
folder of code, so you have two easy options:

- **Let Claude build you one (recommended).** Once Claude is running, just say:
  > "I've never used the terminal or git, and I don't have a project yet. Please
  > create a small starter project for me, set up git, and explain each step in
  > plain language as you go."

  Claude makes the folder, writes a little starter app, and handles all the git
  plumbing for you. *That is the entire point* — you delegate the parts you don't
  know yet.

- **Or make an empty one yourself:**
  ```bash
  mkdir my-first-project
  cd my-first-project
  git init
  ```
  Pick something tiny and real — a to-do list, a one-page personal site. Small is
  good. You're learning the workflow, not building a company on day one.

## Step 5 — Bring in the council and run your first review

From inside your project folder, either follow [START_HERE.md](START_HERE.md) from
"copy the template files" onward, or simply ask Claude:
> "Set up the Claude Council in this project for me."

Then run a health check and your first review:

```bash
bash scripts/setup-council.sh                          # checks what's installed
bash scripts/cod-review.sh "$(cat sample-proposal.txt)"  # your first council review
```

You'll watch several AIs weigh in on the same idea at once, each catching different
things. That's the council.

---

## A gentle note

Everybody starts at zero — including the people who built this. If a step doesn't
work, that isn't you failing; it's just a missing piece. The fastest fix is almost
always to **paste the exact error to Claude and ask, "what does this mean and how do
I fix it?"** That one habit — asking the AI to explain its own errors in plain
language — is most of what separates a beginner from someone who looks like a
power user. Be patient with yourself. You've got this.
