# CLAUDE.md — Project Instructions

This file is automatically read by Claude at the start of every session.
Use it to define project-wide behaviors, constraints, and context.

---

## 🧠 Project Overview

> Replace this section with a brief description of what this project does.

- **Project Name**: my-project
- **Stack**: Python / Node.js / Go (update as needed)
- **Purpose**: Briefly describe the goal of this project
- **Key Contacts**: team@example.com

---

## ⚙️ Essential Commands

```bash
# Install dependencies
npm install         # Node.js
pip install -r requirements.txt  # Python
uv sync             # uv-managed Python

# Run the project
npm run dev
python main.py

# Run tests
npm test
pytest

# Lint & format
npm run lint
ruff check .
```

---

## 🏗️ Architecture Overview

```
project-root/
├── src/           # Main source code
├── tests/         # Test files
├── docs/          # Documentation
├── scripts/       # Utility scripts
└── .claude/       # Claude-specific configuration
```

---

## 📋 Coding Conventions

- Follow the rules in `.claude/rules/` for code style, testing, and API conventions.
- All new modules must have unit tests.
- Use conventional commits: `feat:`, `fix:`, `docs:`, `chore:`, etc.
- Never commit secrets or API keys. Use `.env` files (gitignored).

---

## 🤖 Agent Behavior

- Always read `.claude/rules/` before writing code.
- Use `.claude/commands/` for reusable slash commands.
- Prefer editing existing files over creating new ones unless necessary.
- When unsure about requirements, ask before implementing.
- Run tests after every significant change.

---

## 🔐 Security Rules

- Never expose credentials, tokens, or private keys.
- Sanitize all user inputs.
- Do not log sensitive data.
- Review `.claude/agents/security-auditor.md` before any security-sensitive work.

---

## 📌 Additional Notes

- See `CLAUDE.local.md` for your personal/machine-specific overrides (not committed to git).
- See `.mcp.json` for Model Context Protocol tool configurations.
