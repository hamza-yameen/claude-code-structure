# /fix-issue — Fix a GitHub Issue

Diagnose and fix a specific issue by its number or description.

---

## Usage

```
/fix-issue #123
/fix-issue "users cannot log in after password reset"
/fix-issue [paste error stack trace here]
```

---

## Workflow

Claude must follow this exact workflow when fixing an issue:

### Step 1: Understand the Issue
1. Read the issue description carefully.
2. Identify the affected area of the codebase.
3. Reproduce the bug locally if possible.
4. State the **root cause** before writing any code.

### Step 2: Investigate
```bash
# Find relevant files
grep -r "relevant_function_or_variable" src/
git log --oneline --follow src/affected_file.py

# Check recent changes that may have caused the regression
git log --since="2 weeks ago" --oneline src/
```

### Step 3: Plan the Fix
- Write a 1-3 sentence plan before implementing.
- Identify what tests need to be written.
- Note any related code that may also need updating.

### Step 4: Implement
- Make the minimal change needed to fix the issue.
- Follow `.claude/rules/code-style.md`.
- Do not refactor unrelated code in the same PR.

### Step 5: Test
```bash
# Write a failing test first (TDD)
# Then make it pass

pytest tests/ -k "test_related_to_fix"
npm test -- --testPathPattern="related"
```

### Step 6: Verify
- [ ] The original issue is resolved.
- [ ] No existing tests are broken.
- [ ] A regression test has been added.
- [ ] Edge cases are handled.

---

## Output Format

After fixing the issue, provide:

```
## Issue Summary
[What the bug was]

## Root Cause
[Why it was happening]

## Fix Applied
[What was changed and why]

## Files Changed
- `path/to/file.py` — [what changed]

## Tests Added
- `tests/test_fix.py::test_name` — [what it verifies]

## How to Verify
[Steps to manually verify the fix]
```
