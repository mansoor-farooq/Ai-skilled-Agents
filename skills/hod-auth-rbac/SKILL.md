---
name: hod-auth-rbac
description: Use when building login, sessions, JWT/OAuth, roles, permissions, RBAC, multi-tenant access control, password reset or API keys.
---
# Auth and access control

1. Read the existing auth first. Extend it; never write a second system beside it.
2. Passwords: slow salted hash (argon2/bcrypt), never reversible. Secrets only from env or a vault, never in code or logs.
3. Tokens: short-lived access token, rotating refresh token, server-side revocation. Cookies HttpOnly, Secure, SameSite.
4. Authorization is separate from login: check permission on the server for every action and every object (not only the route).
5. Roles map to permissions in data. Default deny. Admin powers are narrow and audited.
6. Multi-tenant: tenant id comes from the verified token, never from the request body. Test cross-tenant access explicitly.
7. Rate-limit login and reset flows; reset tokens are single-use and expire. Same message for unknown user and wrong password.
8. Verify: allowed call, forbidden call, expired token, other-tenant call, with real output. Else NOT VERIFIED.
