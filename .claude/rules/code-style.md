# Code Style Rules

These rules govern how Claude writes and reviews code in this project.

---

## 🌐 General Principles

1. **Readability over cleverness** — Write code that humans can easily understand.
2. **Consistency** — Follow existing patterns in the codebase before introducing new ones.
3. **Minimal diffs** — Make targeted changes; avoid reformatting unrelated code.
4. **DRY (Don't Repeat Yourself)** — Extract shared logic into functions/modules.
5. **SOLID principles** — Especially Single Responsibility and Open/Closed.

---

## 🐍 Python

- Use **Python 3.11+** features where appropriate.
- Format with **`ruff format`** (replaces black).
- Lint with **`ruff check`**.
- Type hints are **required** for all public functions.
- Docstrings: Use **Google style**.
- Max line length: **88 characters**.
- Prefer `pathlib.Path` over `os.path`.
- Use `dataclasses` or `pydantic` models over raw dicts.

```python
# ✅ Good
def fetch_user(user_id: int) -> User | None:
    """Fetch a user by ID.

    Args:
        user_id: The unique identifier for the user.

    Returns:
        The User object, or None if not found.
    """
    return db.get(User, user_id)

# ❌ Bad
def fetch_user(id):
    return db.get(User, id)
```

---

## 🟨 JavaScript / TypeScript

- Use **TypeScript** for all new code (`.ts`, `.tsx`).
- Format with **Prettier** (config in `.prettierrc`).
- Lint with **ESLint**.
- Prefer `const` over `let`; avoid `var`.
- Use `async/await` instead of `.then()` chains.
- Use named exports over default exports.
- Max line length: **100 characters**.

```typescript
// ✅ Good
export async function fetchUser(userId: string): Promise<User | null> {
  const user = await db.users.findUnique({ where: { id: userId } });
  return user;
}

// ❌ Bad
export default async function(id) {
  return await db.users.findUnique({ where: { id } });
}
```

---

## 📁 File Naming

| Type         | Convention          | Example                   |
|--------------|---------------------|---------------------------|
| Python files | `snake_case.py`     | `user_service.py`         |
| TS files     | `camelCase.ts`      | `userService.ts`          |
| React comps  | `PascalCase.tsx`    | `UserCard.tsx`            |
| Test files   | `*.test.ts`         | `userService.test.ts`     |
| CSS modules  | `*.module.css`      | `UserCard.module.css`     |

---

## 🚫 What NOT to Do

- Do NOT use `any` in TypeScript without a comment explaining why.
- Do NOT use bare `except:` in Python — always catch specific exceptions.
- Do NOT use `print()` for logging — use the `logging` module or `logger`.
- Do NOT leave debug code (`console.log`, `breakpoint()`) in commits.
- Do NOT use magic numbers — define named constants.
