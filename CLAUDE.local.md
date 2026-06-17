# CLAUDE.local.md — Local Overrides (NOT committed to git)

This file contains **your personal, machine-specific** overrides for Claude.
Add this file to `.gitignore`. Never commit it.

---

## 🖥️ Local Environment

```bash
# Local dev server port
PORT=3001

# Local database
DATABASE_URL=postgresql://localhost:5432/mydb_dev

# Local API keys (never commit these)
OPENAI_API_KEY=sk-...
ANTHROPIC_API_KEY=sk-ant-...
```

---

## 🔧 Local Tool Preferences

- Use `nvim` instead of `vim` for file edits.
- My Python interpreter is at: `/usr/local/bin/python3.12`
- Use `pnpm` instead of `npm` on this machine.

---

## 📝 Personal Notes

- Currently working on: [feature branch name]
- TODO for today: [your personal notes]
- Known local issues: [e.g., Docker not running, need VPN for staging]

---

## 🚫 Local Exclusions

- Skip running integration tests locally (too slow without VPN).
- Do not auto-format `.proto` files on this machine.
