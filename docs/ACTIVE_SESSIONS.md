# Active Sessions Ledger

**Purpose:** Prevent merge collisions when multiple Claude sessions work on the same repo simultaneously.

**Rules:**
1. Before any non-trivial edit, add yourself to `## Live now` with your hot files.
2. If another session lists the same files, coordinate or pick different ones.
3. Update your row on task switch and on commit (append SHA).
4. Move yourself to `## Recently ended` when done.
5. Before `firebase deploy` (or any deploy), mark `DEPLOYING` in your row.
6. Never `git add .` — always stage by exact filename.

---

## Live now

| Session ID | Started | Working on | Hot files | Last update | Last commit |
|---|---|---|---|---|---|

---

## Recently ended

| Session ID | Started | Ended | Summary | Final commit |
|---|---|---|---|---|
