# Testing Rules

These rules govern how Claude writes and runs tests in this project.

---

## 🎯 Testing Philosophy

- **Test behavior, not implementation** — Tests should verify what code does, not how.
- **Every PR needs tests** — No new feature or bug fix without a corresponding test.
- **Tests as documentation** — A well-named test is the best form of documentation.
- **Fast by default** — Unit tests should run in milliseconds; mock external dependencies.

---

## 📊 Coverage Requirements

| Category           | Minimum Coverage |
|--------------------|-----------------|
| Overall project    | 80%             |
| Core business logic | 95%            |
| Utility functions  | 90%             |
| API endpoints      | 85%             |

Run coverage: `pytest --cov=src --cov-report=html`

---

## 🐍 Python Tests (pytest)

### File Structure
```
tests/
├── unit/           # Fast, isolated tests
│   ├── test_user_service.py
│   └── test_utils.py
├── integration/    # Tests with real DB/services
│   └── test_api.py
└── e2e/            # End-to-end tests
    └── test_checkout_flow.py
```

### Test Naming
```python
# Pattern: test_<function>_<scenario>_<expected_result>
def test_fetch_user_with_valid_id_returns_user():
    ...

def test_fetch_user_with_invalid_id_returns_none():
    ...

def test_fetch_user_when_db_down_raises_connection_error():
    ...
```

### Fixtures & Mocking
```python
import pytest
from unittest.mock import MagicMock, patch

@pytest.fixture
def mock_db():
    """Provide a mock database session."""
    db = MagicMock()
    db.get.return_value = User(id=1, name="Test User")
    return db

def test_fetch_user_calls_db(mock_db):
    result = fetch_user(user_id=1, db=mock_db)
    mock_db.get.assert_called_once_with(User, 1)
    assert result.name == "Test User"
```

---

## 🟨 TypeScript Tests (Jest / Vitest)

### Test Naming
```typescript
describe('fetchUser', () => {
  it('returns a user when given a valid ID', async () => { ... });
  it('returns null when user does not exist', async () => { ... });
  it('throws an error when the database is unavailable', async () => { ... });
});
```

### Mocking
```typescript
import { vi } from 'vitest';

vi.mock('../db', () => ({
  users: {
    findUnique: vi.fn().mockResolvedValue({ id: '1', name: 'Test User' }),
  },
}));
```

---

## 🚀 Running Tests

```bash
# Python
pytest                            # All tests
pytest tests/unit/                # Unit only
pytest -k "test_fetch_user"       # By name
pytest --cov=src                  # With coverage

# TypeScript
npm test                          # All tests
npm test -- --watch               # Watch mode
npm test -- --coverage            # With coverage
```

---

## 🚫 Test Anti-Patterns

- ❌ **No `time.sleep()` in tests** — Use mocks or async utilities instead.
- ❌ **No shared mutable state** between tests.
- ❌ **No tests that depend on order** — Each test must be independent.
- ❌ **No hard-coded credentials** in test files.
- ❌ **No skipped tests without a comment** explaining why.

```python
# ❌ Bad
@pytest.mark.skip  # Never do this without explanation

# ✅ Good
@pytest.mark.skip(reason="Blocked by issue #123 — external service down")
```
