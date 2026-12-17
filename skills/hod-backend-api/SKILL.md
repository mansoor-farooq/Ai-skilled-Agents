---
name: hod-backend-api
description: Use when building or changing backend APIs, REST/GraphQL endpoints, services, controllers, validation, error handling or integrations (Node, .NET, Python, any stack).
---
# Backend API

1. Read first: existing routes, error format, auth middleware, naming. Match them; do not impose a new style.
2. Contract before code: method, path, request/response shape, status codes, error body. Write it down in 5-10 lines.
3. Validate input at the edge; never trust client data. Reject unknown/oversized fields.
4. One error shape everywhere (code, message, field). No stack traces to clients; log them with a request id.
5. Safe by default: authz check on every route, pagination on every list, idempotency for retried writes, timeouts on outbound calls.
6. Keep handlers thin: parse, call service, map result. Business rules live in the service layer.
7. Versioning: additive changes only; a breaking change needs a new version or a migration note.
8. Verify: one happy-path call, one validation failure, one unauthorized call, with real output shown. Else NOT VERIFIED.
