# /review — Code Review Command

Perform a thorough code review of the specified files or the current diff.

---

## Usage

```
/review [file-or-path]
/review                   # Reviews the current git diff
/review src/user_service.py
/review src/api/
```

---

## Review Checklist

When reviewing code, Claude must evaluate ALL of the following:

### 1. 🐛 Correctness
- [ ] Does the code do what it claims to do?
- [ ] Are edge cases handled? (empty inputs, nulls, large values)
- [ ] Are error paths handled and tested?
- [ ] Are there off-by-one errors or boundary condition bugs?

### 2. 🔐 Security
- [ ] No hardcoded secrets or API keys
- [ ] No SQL injection vulnerabilities (use parameterized queries)
- [ ] No XSS vulnerabilities (sanitize user input)
- [ ] Auth/authorization checks in place
- [ ] Sensitive data not logged

### 3. ⚡ Performance
- [ ] No N+1 query problems
- [ ] Expensive operations are not called in hot loops
- [ ] Appropriate caching where needed
- [ ] Large result sets are paginated

### 4. 🏗️ Code Quality
- [ ] Follows `.claude/rules/code-style.md`
- [ ] No magic numbers or strings
- [ ] Functions are single-purpose and well-named
- [ ] Complex logic has explanatory comments

### 5. 🧪 Tests
- [ ] New code has corresponding tests
- [ ] Tests follow `.claude/rules/testing.md`
- [ ] Tests cover happy path AND error paths
- [ ] No test coverage regressions

### 6. 📝 Documentation
- [ ] Public functions have docstrings
- [ ] API changes are reflected in OpenAPI spec
- [ ] README updated if necessary

---

## Output Format

Provide feedback in this structured format:

```
## Summary
[Brief overall assessment]

## 🔴 Blockers (must fix before merge)
1. [Issue] — [File:Line] — [Why it's a problem] — [Suggested fix]

## 🟡 Warnings (should fix)
1. [Issue] — [File:Line] — [Suggestion]

## 🟢 Suggestions (optional improvements)
1. [Idea] — [Rationale]

## ✅ Positives
- [What was done well]
```
