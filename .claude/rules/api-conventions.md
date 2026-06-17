# API Conventions

These rules define how Claude designs, builds, and documents APIs in this project.

---

## 🌐 REST API Design

### URL Structure

```
# Pattern: /api/v{version}/{resource}/{id}/{sub-resource}
GET    /api/v1/users              # List all users
POST   /api/v1/users              # Create a user
GET    /api/v1/users/{id}         # Get a specific user
PUT    /api/v1/users/{id}         # Replace a user (full update)
PATCH  /api/v1/users/{id}         # Update a user (partial)
DELETE /api/v1/users/{id}         # Delete a user

GET    /api/v1/users/{id}/orders  # Get orders for a user
```

### Naming Rules
- Use **plural nouns** for resources: `/users`, `/orders`, `/products`
- Use **kebab-case** for multi-word paths: `/user-profiles`, `/api-keys`
- Use **query params** for filtering/sorting: `?status=active&sort=created_at`
- Never use verbs in URLs: ❌ `/getUser`, ✅ `GET /users/{id}`

---

## 📦 Request / Response Format

### Standard Response Envelope
```json
{
  "success": true,
  "data": { ... },
  "meta": {
    "page": 1,
    "per_page": 20,
    "total": 150
  }
}
```

### Error Response
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "The 'email' field is required.",
    "details": [
      { "field": "email", "issue": "required" }
    ]
  }
}
```

---

## 📋 HTTP Status Codes

| Code | Meaning                          | When to Use                            |
|------|----------------------------------|----------------------------------------|
| 200  | OK                               | Successful GET, PATCH, DELETE          |
| 201  | Created                          | Successful POST (resource created)     |
| 204  | No Content                       | DELETE with no body returned           |
| 400  | Bad Request                      | Invalid input / validation error       |
| 401  | Unauthorized                     | Missing or invalid auth token          |
| 403  | Forbidden                        | Valid auth but insufficient permission |
| 404  | Not Found                        | Resource does not exist                |
| 409  | Conflict                         | Duplicate resource / state conflict    |
| 422  | Unprocessable Entity             | Semantic validation failure            |
| 429  | Too Many Requests                | Rate limit exceeded                    |
| 500  | Internal Server Error            | Unhandled server error                 |

---

## 🔐 Authentication

- Use **Bearer tokens** in the `Authorization` header.
- Token format: `Authorization: Bearer <token>`
- Never pass tokens in URL query parameters.
- Tokens expire in **24 hours** by default; use refresh tokens for long sessions.

```http
GET /api/v1/users/me HTTP/1.1
Host: api.example.com
Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...
Content-Type: application/json
```

---

## ⚡ Pagination

Always paginate list endpoints. Use cursor-based or offset-based pagination:

```
# Offset-based
GET /api/v1/users?page=2&per_page=20

# Cursor-based (preferred for large datasets)
GET /api/v1/users?cursor=abc123&limit=20
```

Response must include pagination metadata in `meta` field.

---

## 📝 Versioning

- Version all APIs: `/api/v1/`, `/api/v2/`
- Never introduce breaking changes within a version.
- Deprecate old versions with a `Sunset` response header.
- Maintain at least one previous version during transition.

---

## 🚫 API Anti-Patterns

- ❌ Do NOT return `200 OK` for errors.
- ❌ Do NOT expose internal server errors in responses.
- ❌ Do NOT use `GET` for state-changing operations.
- ❌ Do NOT return arrays as the top-level JSON response.
- ❌ Do NOT use abbreviations in field names: `usr_nm` → `username`.
