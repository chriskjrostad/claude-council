#!/bin/bash
# Claude Council — Setup & Health Check
# Run: bash scripts/setup-council.sh
#
# Checks which AI CLIs are installed, tests connections,
# and walks you through getting the Council of Developers running.
#
# ⚠️  WINDOWS USERS: Run this in Git Bash, NOT PowerShell or Command Prompt.
#     Install Git for Windows (https://git-scm.com/download/win) if you
#     don't have Git Bash yet. See ONBOARDING.md Step 1.

# Detect if running in PowerShell/CMD by accident
if [ -n "$PSModulePath" ] && [ -z "$BASH_VERSION" ]; then
  echo "ERROR: This script requires Bash. You appear to be in PowerShell."
  echo "Open Git Bash instead (Start menu → Git Bash) and try again."
  echo "See ONBOARDING.md Step 1 for details."
  exit 1
fi

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Claude Council — Setup & Health Check     ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════╝${NC}"
echo ""

PASS=0
WARN=0
FAIL=0

# ── Personalization ─────────────────────────────────────────────
PROFILE="memory/user_profile.md"
if [ -f "$PROFILE" ]; then
  USERNAME=$(grep "^name:" "$PROFILE" 2>/dev/null | sed 's/name: //')
  echo -e "${GREEN}Welcome back, $USERNAME!${NC}"
  echo ""
else
  echo -e "${BLUE}First time setup — let's personalize your council.${NC}"
  echo ""
  read -p "  Your name: " USERNAME
  read -p "  Project name: " PROJECTNAME
  read -p "  Your timezone (e.g. America/Chicago): " TZ_INPUT
  read -p "  Response style — terse or detailed? [terse]: " STYLE
  STYLE=${STYLE:-terse}

  mkdir -p memory
  cat > "$PROFILE" <<PROFILE_EOF
---
name: $USERNAME
description: Project owner profile — loaded at session start so Claude knows who it's working with
type: user
---

name: $USERNAME
project: $PROJECTNAME
timezone: $TZ_INPUT
response_style: $STYLE
setup_date: $(date +%Y-%m-%d)

How to apply: Address $USERNAME by name. Use $TZ_INPUT for all time references. Keep responses ${STYLE}. This is their project — they know the domain better than you do.
PROFILE_EOF

  echo ""
  echo -e "  ${GREEN}✓${NC} Profile saved to $PROFILE"
  echo -e "  Every new session will know your name, timezone, and preferences."
  echo ""

  # Also inject project name into CLAUDE.md if it still has the placeholder
  if [ -f "CLAUDE.md" ] && grep -q "\[Your Project\]" CLAUDE.md; then
    # sed -i.bak works on both GNU (Linux) and BSD (macOS) sed; remove the backup after.
    for tf in CLAUDE.md AGENTS.md GEMINI.md OLLAMA.md; do
      [ -f "$tf" ] && sed -i.bak "s/\[Your Project\]/$PROJECTNAME/g" "$tf" && rm -f "$tf.bak"
    done
    echo -e "  ${GREEN}✓${NC} Updated template files with project name: $PROJECTNAME"
  fi
fi

# ── Check 0: Core tools (git + Node.js) ─────────────────────────
# The council uses git under the hood and needs Node/npm to install the AI CLIs.
# Presence checks only — we never probe auth state (that can hang the shell).
echo -e "${BLUE}[core]${NC} git + Node.js..."
if command -v git &> /dev/null; then
  echo -e "  ${GREEN}✓${NC} git installed"
  PASS=$((PASS+1))
else
  echo -e "  ${RED}✗${NC} git not found — the council uses git behind the scenes."
  echo -e "      Install: https://git-scm.com/downloads"
  echo -e "      (On Windows, that download also gives you the 'Git Bash' shell — run this script there.)"
  FAIL=$((FAIL+1))
fi
if command -v node &> /dev/null; then
  echo -e "  ${GREEN}✓${NC} Node.js installed ($(node --version 2>/dev/null))"
  PASS=$((PASS+1))
else
  echo -e "  ${RED}✗${NC} Node.js not found — needed (via npm) to install the AI CLIs."
  echo -e "      Install the LTS version: https://nodejs.org"
  FAIL=$((FAIL+1))
fi

# ── Check 1: Claude Code ────────────────────────────────────────
echo -e "${BLUE}[1/6]${NC} Claude Code (Lead Developer)..."
if command -v claude &> /dev/null; then
  VER=$(claude --version 2>/dev/null || echo "unknown")
  echo -e "  ${GREEN}✓${NC} Installed: $VER"
  PASS=$((PASS+1))
else
  echo -e "  ${RED}✗${NC} Not found. Install: npm i -g @anthropic-ai/claude-code@latest"
  FAIL=$((FAIL+1))
fi

# ── Check 2: Gemini CLI ─────────────────────────────────────────
echo -e "${BLUE}[2/6]${NC} Gemini CLI (Architect / Skeptic / UX Lead)..."
if command -v gemini &> /dev/null; then
  echo -e "  ${GREEN}✓${NC} Installed"
  # Test auth
  if gemini -p "respond with just OK" 2>/dev/null | grep -qi "ok"; then
    echo -e "  ${GREEN}✓${NC} Authenticated and responding"
  else
    echo -e "  ${YELLOW}⚠${NC} Installed but auth may need setup. Run: gemini"
    WARN=$((WARN+1))
  fi
  PASS=$((PASS+1))
else
  echo -e "  ${YELLOW}⚠${NC} Not found. Install: npm i -g @anthropic-ai/gemini-cli"
  echo -e "      Optional but recommended — powers 3 of 5 COD reviewers."
  WARN=$((WARN+1))
fi

# ── Check 3: Codex CLI ──────────────────────────────────────────
echo -e "${BLUE}[3/6]${NC} Codex CLI (Code Reviewer)..."
if command -v codex &> /dev/null; then
  echo -e "  ${GREEN}✓${NC} Installed"
  PASS=$((PASS+1))
else
  echo -e "  ${YELLOW}⚠${NC} Not found. Install: npm i -g @openai/codex"
  echo -e "      Requires ChatGPT Plus subscription. Optional — Gemini can cover code review."
  WARN=$((WARN+1))
fi

# ── Check 4: Ollama ─────────────────────────────────────────────
echo -e "${BLUE}[4/6]${NC} Ollama (Edge Case Hunter — local, free)..."
if command -v ollama &> /dev/null; then
  echo -e "  ${GREEN}✓${NC} Installed"
  # Check if a model is available
  if ollama list 2>/dev/null | grep -q "qwen3"; then
    echo -e "  ${GREEN}✓${NC} qwen3 model available"
    PASS=$((PASS+1))
  elif ollama list 2>/dev/null | grep -q "."; then
    MODELS=$(ollama list 2>/dev/null | tail -n +2 | awk '{print $1}' | head -3 | tr '\n' ', ')
    echo -e "  ${YELLOW}⚠${NC} Available models: $MODELS"
    echo -e "      Recommended: ollama pull qwen3:8b"
    WARN=$((WARN+1))
  else
    echo -e "  ${YELLOW}⚠${NC} No models pulled. Run: ollama pull qwen3:8b"
    WARN=$((WARN+1))
  fi
else
  echo -e "  ${YELLOW}⚠${NC} Not found. Install from https://ollama.ai"
  echo -e "      Free, runs locally, no API key needed. Highly recommended."
  WARN=$((WARN+1))
fi

# ── Check 5: Template files ─────────────────────────────────────
echo -e "${BLUE}[5/6]${NC} Template files..."
TEMPLATES=("CLAUDE.md" "AGENTS.md" "GEMINI.md" "OLLAMA.md" "TASKBOARD.md" "docs/ACTIVE_SESSIONS.md")
MISSING=0
for f in "${TEMPLATES[@]}"; do
  if [ ! -f "$f" ]; then
    echo -e "  ${RED}✗${NC} Missing: $f"
    MISSING=$((MISSING+1))
  fi
done
if [ $MISSING -eq 0 ]; then
  echo -e "  ${GREEN}✓${NC} All template files present"
  PASS=$((PASS+1))
else
  echo -e "  ${RED}✗${NC} $MISSING template files missing. Copy them from the claude-council package."
  FAIL=$((FAIL+1))
fi

# ── Check 6: Memory directory ───────────────────────────────────
echo -e "${BLUE}[6/6]${NC} Memory directory..."
if [ -d "memory" ] && [ -f "memory/MEMORY.md" ]; then
  COUNT=$(find memory -name "*.md" -type f | wc -l)
  echo -e "  ${GREEN}✓${NC} Found: $COUNT memory files"
  PASS=$((PASS+1))
elif [ -d "memory" ]; then
  echo -e "  ${YELLOW}⚠${NC} Directory exists but no MEMORY.md index. Creating..."
  echo "# Project Memory" > memory/MEMORY.md
  echo "" >> memory/MEMORY.md
  echo "Add lessons, feedback, and project context here." >> memory/MEMORY.md
  echo -e "  ${GREEN}✓${NC} Created memory/MEMORY.md"
  PASS=$((PASS+1))
else
  echo -e "  ${YELLOW}⚠${NC} No memory directory. Creating..."
  mkdir -p memory
  echo "# Project Memory" > memory/MEMORY.md
  echo "" >> memory/MEMORY.md
  echo "Add lessons, feedback, and project context here." >> memory/MEMORY.md
  echo -e "  ${GREEN}✓${NC} Created memory/ with MEMORY.md"
  PASS=$((PASS+1))
fi

# ── Check 7: GBrain (optional — semantic knowledge graph) ───────
echo -e "${BLUE}[7/8]${NC} GBrain (optional — semantic memory with knowledge graph)..."
if command -v bun &> /dev/null; then
  echo -e "  ${GREEN}✓${NC} Bun runtime installed (required by gbrain)"

  if [ -d "$HOME/.gbrain" ] || [ -f "$HOME/.gbrain/config.json" ]; then
    echo -e "  ${GREEN}✓${NC} GBrain brain directory exists at ~/.gbrain"
    PASS=$((PASS+1))
  else
    echo -e "  ${YELLOW}⚠${NC} GBrain not configured yet."
    echo ""
    read -p "  Install GBrain? (y/n) [n]: " INSTALL_GBRAIN
    if [ "$INSTALL_GBRAIN" == "y" ]; then
      echo ""
      echo "  Setting up GBrain..."
      echo ""

      # Check for Ollama embeddings model
      if command -v ollama &> /dev/null; then
        if ! ollama list 2>/dev/null | grep -q "nomic-embed-text"; then
          echo "  Pulling nomic-embed-text model for embeddings..."
          ollama pull nomic-embed-text 2>/dev/null || echo "  (pull failed — you can run 'ollama pull nomic-embed-text' manually)"
        else
          echo -e "  ${GREEN}✓${NC} nomic-embed-text model available"
        fi
      else
        echo -e "  ${YELLOW}⚠${NC} Ollama not installed — gbrain needs it for embeddings."
        echo "      Install Ollama first (https://ollama.ai), then re-run this setup."
      fi

      # Clone gbrain if not already present
      GBRAIN_DIR="$HOME/gbrain"
      if [ ! -d "$GBRAIN_DIR" ]; then
        echo "  Cloning garrytan/gbrain..."
        git clone https://github.com/garrytan/gbrain.git "$GBRAIN_DIR" 2>/dev/null || {
          echo -e "  ${RED}✗${NC} Clone failed. Install manually: git clone https://github.com/garrytan/gbrain.git ~/gbrain"
          WARN=$((WARN+1))
        }
      else
        echo -e "  ${GREEN}✓${NC} GBrain source already at $GBRAIN_DIR"
      fi

      # Install deps
      if [ -d "$GBRAIN_DIR" ]; then
        echo "  Installing gbrain dependencies..."
        (cd "$GBRAIN_DIR" && bun install 2>/dev/null) || echo "  (bun install failed — try manually in ~/gbrain)"
      fi

      # Add to Claude server.json
      CLAUDE_SERVER="$HOME/.claude/server.json"
      if [ -f "$CLAUDE_SERVER" ]; then
        if grep -q "gbrain" "$CLAUDE_SERVER"; then
          echo -e "  ${GREEN}✓${NC} GBrain already in Claude server.json"
        else
          echo -e "  ${YELLOW}⚠${NC} Add gbrain to $CLAUDE_SERVER manually:"
          echo '      "gbrain": {'
          echo '        "command": "bun",'
          echo "        \"args\": [\"run\", \"$GBRAIN_DIR/src/cli.ts\", \"serve\"]"
          echo '      }'
        fi
      else
        echo -e "  ${YELLOW}⚠${NC} No Claude server.json found at $CLAUDE_SERVER"
        echo "      Create it and add the gbrain MCP server config."
      fi

      echo ""
      echo -e "  ${GREEN}✓${NC} GBrain setup started. Run 'bun run $GBRAIN_DIR/src/cli.ts doctor' to verify."
      PASS=$((PASS+1))
    else
      echo -e "  Skipped. You can install GBrain later — the council works without it."
      echo "  Memory files in memory/ are the flat-file fallback."
      WARN=$((WARN+1))
    fi
  fi
else
  echo -e "  ${YELLOW}⚠${NC} Bun not installed (required by GBrain). Install from https://bun.sh"
  echo "      GBrain is optional — memory/ directory works as a flat-file fallback."
  WARN=$((WARN+1))
fi

# ── Check 8: User profile ──────────────────────────────────────
echo -e "${BLUE}[8/8]${NC} User profile..."
if [ -f "$PROFILE" ]; then
  echo -e "  ${GREEN}✓${NC} Profile exists: $(grep 'name:' "$PROFILE" | head -1)"
  PASS=$((PASS+1))
else
  echo -e "  ${YELLOW}⚠${NC} No profile — run setup again to create one."
  WARN=$((WARN+1))
fi

# ── Summary ────────────────────────────────────────────────