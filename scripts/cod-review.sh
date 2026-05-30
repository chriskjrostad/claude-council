#!/bin/bash
# COD Review — runs available AI reviewers in parallel, saves timestamped feedback
#
# Usage:
#   ./scripts/cod-review.sh                    # review last commit
#   ./scripts/cod-review.sh --uncommitted      # review staged changes
#   ./scripts/cod-review.sh "custom question"  # ask all reviewers a question
#
# Output: cod-reviews/YYYY-MM-DD_HHMMSS_<commit>.md
# Auto-purges reviews older than 7 days

set -e

# ── Portable timeout ────────────────────────────────────────────
# macOS has no `timeout` by default (coreutils ships it as `gtimeout`).
# Fall back to running the command with no timeout if neither exists.
if command -v timeout &> /dev/null; then
  TIMEOUT_BIN="timeout"
elif command -v gtimeout &> /dev/null; then
  TIMEOUT_BIN="gtimeout"
else
  TIMEOUT_BIN=""
fi
run_to() {  # run_to <seconds> <command...>
  local secs="$1"; shift
  if [ -n "$TIMEOUT_BIN" ]; then "$TIMEOUT_BIN" "$secs" "$@"; else "$@"; fi
}

REVIEWS_DIR="cod-reviews"
mkdir -p "$REVIEWS_DIR"

# ── Purge old reviews (>7 days) ─────────────────────────────────
find "$REVIEWS_DIR" -name "*.md" -mtime +7 -delete 2>/dev/null || true

# ── Determine what to review ────────────────────────────────────
if [ "$1" == "--uncommitted" ]; then
  SUBJECT="Staged changes"
  DIFF=$(git diff --cached)
  COMMIT="uncommitted"
elif [ -n "$1" ]; then
  SUBJECT="$1"
  DIFF=$(git diff HEAD~1 HEAD 2>/dev/null || echo "(no recent diff)")
  COMMIT=$(git rev-parse --short HEAD 2>/dev/null || echo "none")
else
  SUBJECT="Last commit: $(git log --oneline -1 2>/dev/null || echo 'unknown')"
  DIFF=$(git diff HEAD~1 HEAD 2>/dev/null || echo "(no recent diff)")
  COMMIT=$(git rev-parse --short HEAD 2>/dev/null || echo "none")
fi

TIMESTAMP=$(date +%Y-%m-%d_%H%M%S)
OUTFILE="$REVIEWS_DIR/${TIMESTAMP}_${COMMIT}.md"

echo "# COD Review — $TIMESTAMP" > "$OUTFILE"
echo "**Subject:** $SUBJECT" >> "$OUTFILE"
echo "**Commit:** $COMMIT" >> "$OUTFILE"
echo "" >> "$OUTFILE"

# Trim diff to last ~200 lines to keep prompts manageable
TRIMMED_DIFF=$(echo "$DIFF" | tail -200)

PROMPT="Review this change for a production codebase. Subject: $SUBJECT

Diff (last 200 lines):
$TRIMMED_DIFF

Give your verdict: ✅ (ship it), ⚠️ (concerns but shippable), or ❌ (block). Be specific — file paths, line numbers, concrete issues. Under 150 words."

# ── Run reviewers in parallel ───────────────────────────────────
PIDS=""
TIMEOUT=120

# Gemini (if available)
if command -v gemini &> /dev/null; then
  echo "Starting Gemini review..."
  (
    echo "## Gemini (Architecture + UX)" >> "$OUTFILE.gemini"
    echo "" >> "$OUTFILE.gemini"
    run_to $TIMEOUT gemini -p "$PROMPT" 2>/dev/null | tail -40 >> "$OUTFILE.gemini" || echo "(Gemini timed out or errored)" >> "$OUTFILE.gemini"
    echo "" >> "$OUTFILE.gemini"
  ) &
  PIDS="$PIDS $!"
fi

# Codex (if available)
if command -v codex &> /dev/null; then
  echo "Starting Codex review..."
  (
    echo "## Codex (Code Quality + Security)" >> "$OUTFILE.codex"
    echo "" >> "$OUTFILE.codex"
    run_to $TIMEOUT codex -p "$PROMPT" 2>/dev/null | tail -40 >> "$OUTFILE.codex" || echo "(Codex timed out or errored)" >> "$OUTFILE.codex"
    echo "" >> "$OUTFILE.codex"
  ) &
  PIDS="$PIDS $!"
fi

# Ollama (if available and running)
if command -v ollama &> /dev/null && curl -s http://localhost:11434/api/tags > /dev/null 2>&1; then
  MODEL=$(ollama list 2>/dev/null | tail -n +2 | awk '{print $1}' | head -1)
  if [ -n "$MODEL" ]; then
    echo "Starting Ollama ($MODEL) review..."
    (
      echo "## Ollama — $MODEL (Edge Cases)" >> "$OUTFILE.ollama"
      echo "" >> "$OUTFILE.ollama"
      echo "$PROMPT" | run_to $TIMEOUT ollama run "$MODEL" 2>/dev/null | tail -40 >> "$OUTFILE.ollama" || echo "(Ollama timed out or errored)" >> "$OUTFILE.ollama"
      echo "" >> "$OUTFILE.ollama"
    ) &
    PIDS="$PIDS $!"
  fi
fi

# ── Wait for all reviewers ──────────────────────────────────────
if [ -z "$PIDS" ]; then
  echo "No reviewers available! Install at least one: gemini, codex, or ollama."
  echo "Run: bash scripts/setup-council.sh"
  exit 1
fi

echo "Waiting for reviewers..."
for PID in $PIDS; do
  wait $PID 2>/dev/null || true
done

# ── Assemble report ─────────────────────────────────────────────
for ext in gemini codex ollama; do
  if [ -f "$OUTFILE.$ext" ]; then
    cat "$OUTFILE.$ext" >> "$OUTFILE"
    rm "$OUTFILE.$ext"
  fi
done

echo "" >> "$OUTFILE"
echo "---" >> "$OUTFILE"
echo "_This is advisory — final call is always yours._" >> "$OUTFILE"

echo ""
echo "Review saved: $OUTFILE"
echo ""
cat "$OUTFILE"
