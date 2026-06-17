# 🤖 Structured Claude Code Ecosystem

[![Claude Code Compatible](https://img.shields.io/badge/Claude%20Code-Compatible-orange?style=for-the-badge&logo=anthropic)](https://docs.anthropic.com/claude-code)
[![Architecture](https://img.shields.io/badge/Architecture-Standardized-blue?style=for-the-badge)](https://github.com/features/actions)
[![Security Guard](https://img.shields.io/badge/Security-Sandboxed-success?style=for-the-badge)](https://docs.anthropic.com/claude-code/hooks)

Most engineers using Claude and AI coding tools are only getting about **30%** of their real value.

It's common to see AI agents plugged into codebases with **one configuration file, no guardrails, and no review layer**. In these setups, agents act as simple prompt completion engines rather than robust developers. 

**The lesson is not about the model. It's about structure.**

As AI agents transition from code suggestion tools to active co-engineers with terminal and file system access, structure stops being optional. They need clear rules, permission models, coding standards, and discrete responsibilities. A bad prompt is annoying; a bad permission model or lack of guardrails is a security risk.

---

## 🏗️ The `.claude/` Architecture

This repository showcases a production-ready, standardized environment configuration for Claude Code that structures AI behavior and keeps development secure.

```
.claude/
├── agents/             # Role-based markdown files (Personas)
├── commands/           # Custom executable workflows (e.g., /review, /fix-issue)
├── hooks/              # Script validation & safety guards (Pre/Post tool hooks)
├── rules/              # Codebase style, API design, & testing standards
├── settings.json       # Permission boundaries and global environments
└── skills/             # Isolated deployment and infrastructure runbooks
```

### 📦 Component Breakdown

| Directory | Purpose | Example File / Implementation |
| :--- | :--- | :--- |
| **`agents/`** | Defines isolated developer personas with highly focused responsibilities and checklists. | [`code-reviewer.md`](file://.claude/agents/code-reviewer.md), [`security-auditor.md`](file://.claude/agents/security-auditor.md) |
| **`commands/`** | Reusable, structured slash commands for standard developer workflows. | [`review.md`](file://.claude/commands/review.md), [`fix-issue.md`](file://.claude/commands/fix-issue.md) |
| **`hooks/`** | Scripts executing before/after tool runs to validate and secure system commands. | [`validate-bash.sh`](file://.claude/hooks/validate-bash.sh) |
| **`rules/`** | Enforces coding conventions, testing parameters, and REST API conventions. | [`api-conventions.md`](file://.claude/rules/api-conventions.md), `code-style.md` |
| **`skills/`** | Isolated deployment and environment-specific checklists and rollback runbooks. | [`deploy/SKILL.md`](file://.claude/skills/deploy/SKILL.md) |

---

## 🔄 Execution Workflow

Here is how the structured pipeline handles developer prompts and executes commands safely:

```mermaid
flowchart TD
    User([User Request]) --> Claude[Claude Code]
    
    subgraph Config [Context & Settings]
        Claude --> CL_MD[CLAUDE.md & CLAUDE.local.md]
        Claude --> SET["settings.json (Permissions/Env)"]
    end
    
    subgraph Pipeline [".claude/ Directory"]
        Claude -->|1. Delegate Role| Agents["agents/<br>(Isolated Personas)"]
        Claude -->|2. Invoke Workflow| Commands["commands/<br>(Reusable Commands)"]
        Claude -->|3. Pre-execute Gate| Hooks["hooks/<br>(Bash Validation Hook)"]
        Claude -->|4. Style & Safety Rules| Rules["rules/<br>(Coding & API Standards)"]
        Claude -->|5. Deploy Tasks| Skills["skills/<br>(Deployment Skill)"]
    end
    
    Hooks -->|Block / Allow| Exec[Command Execution]
    Rules -->|Audit / Guide| Exec
    Skills -->|Automate Deploy| Exec
```

---

## 🛠️ Key Security and Safety Features

This ecosystem incorporates strict guardrails to prevent typical issues that arise from letting autonomous agents modify your environment:

1. **Bash Command Validation (`hooks/validate-bash.sh`)**: Runs before any shell tool executes. It parses command input via JSON, blocks destructive operations (e.g., `rm -rf /`, fork bombs, raw unverified curl downloads), and acts as a production guard checking database commands.
2. **Secret Leak Guard**: Analyzes commands for variables attempting to echo or print keys, tokens, or configuration variables, raising a warning prior to stdout exposure.
3. **Explicit Permissions Boundaries**: Defined inside `settings.json`, explicitly listing allowed prefixes (`npm`, `pytest`, `git`) while denying dangerous scripts or privilege escalation commands.

---

## 👨‍💻 Created By

This structured framework was designed and implemented by:

### **Hamza Yameen**
*Senior Software Engineer & Product Builder*

*   **Portfolio:** [hamzayameen.com](https://hamzayameen.com)
*   **LinkedIn:** [in/hamza-yameen](https://www.linkedin.com/in/hamza-yameen/)
*   **Specialties:** Backend Architecture (Node/Python), Full-Stack Systems, and Production AI Integration (RAG Systems, Autonomous AI Agent Workflows).

---

## 💬 Let's Connect

How are you organizing AI agents in your codebase? 

Feel free to reach out, fork this structure, or check out my portfolio! 

**Ping if you have any questions!**
