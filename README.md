# Competitive Programming Prep

A self-contained 16-week (112-day) real competitive-programming prep template: a roadmap (`CLAUDE.md`), a local progress dashboard (`cp_dashboard.html`), and a Claude Code mentor skill (`cp-buddy`) that teaches, quizzes, and walks through contest problems with you.

This repo is docs/dashboard only — it does not hold contest solutions or template code. Point `config.json`'s `codingRepoPath` at wherever you keep those (defaults to a sibling `../codingPractice/cp`).

## Quickstart

1. Clone this repo.
2. Bootstrap the `study-cp` command for your shell:
   - macOS/Linux/WSL/Git-Bash: `bash init.sh`, then `source ~/.zshrc` (or `~/.bashrc`)
   - Windows PowerShell: `.\init.ps1`, then `. $PROFILE`
3. Run `study-cp` from anywhere — it starts the local dashboard server (opens `cp_dashboard.html` in your browser automatically) and drops you into `claude` in this repo.
4. Inside Claude Code, run `/init-cp <your name>` — this fills in your name and start/end dates across `CLAUDE.md`, and resets progress to a clean slate.
5. Say "let's do CP" (or just start chatting) to kick off a session with the `cp-buddy` skill.

## What's here

| File | Purpose |
|---|---|
| `CLAUDE.md` | The 16-week roadmap: phases, topics, resources, diagnosis framework |
| `cp_dashboard.html` | Local tracker UI — phase/week/day checklist, flag/backlog tabs, CF/AtCoder rating widget |
| `tracker-server.py` | Tiny stdlib-only Python server that serves the dashboard and persists its state to `cp-progress.json` |
| `config.json` | Your name, start date, and coding-practice repo path |
| `.claude/commands/init-cp.md` | `/init-cp` — personalize + reset progress |
| `.claude/skills/cp-buddy/SKILL.md` | The mentor skill Claude Code uses in this repo |

`tracker-server.py` requires Python 3 (`python3` on macOS/Linux, `python` on Windows) — no other dependencies.
