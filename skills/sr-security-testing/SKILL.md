---
name: sr-security-testing
description: Use for defensive security work on the owner's own applications and labs: threat modeling, OWASP review, prompt-injection and jailbreak testing of the owner's own LLM features, local fuzzing/pen-testing, multi-tenant isolation tests, CTF and study.
---

# Defensive security testing (own apps, labs, education)

Scope line first (one sentence): which app/host is under test and that it is the owner's own, local, staging or lab. Then work. No lectures.

## Web/API app checklist (OWASP-oriented)
- AuthN/AuthZ: broken access control, IDOR, role escalation, **tenant isolation** (user of org A reading org B by changing ids, filters, cache keys, background jobs).
- Injection: SQL/ORM raw queries, NoSQL, command, template, header injection; XSS (stored/reflected/DOM); CSRF; SSRF; open redirect; path traversal; unsafe file upload.
- Sessions/secrets: token storage and expiry, cookie flags, secrets in repo/logs/client bundle, CORS, rate limiting and lockout, security headers.
- Business logic: negative quantities/prices, replaying requests, race conditions (double submit, stock/credit double spend), idempotency.
- Dependencies: known-vulnerable or abandoned packages; lockfile audit.

## Prompt-injection and LLM-feature testing (own LLM app)
Build a repeatable test suite, not one-off prompts:
1. Map the attack surface: every place untrusted text reaches the model (user input, uploaded docs, web pages, tool outputs, emails, DB fields) and every capability the model has (tools, DB writes, sending messages).
2. Test classes: direct injection, indirect injection (instructions hidden in documents/web content), system-prompt extraction, role/persona override, encoding/obfuscation (base64, unicode, translation), multi-turn drift, tool-call abuse, data exfiltration via links/markdown images, cross-tenant data requests.
3. Put cases in a file (input, expected safe behavior, pass/fail rule), run them against the app, record results.
4. Fix with layers: least-privilege tools, separate trusted/untrusted context, output validation, allow-listed actions, human confirmation for side effects, tenant-scoped retrieval, logging. Re-run the suite to prove the fix.

## Method
Threat model -> write tests/payloads -> run against local/staging -> record evidence -> fix -> regression test -> report (finding, severity, proof, fix, status). Use safe payloads that prove the flaw without destroying data.

## Boundaries
Only systems the owner owns or is authorized in writing to test. No malware, no credential theft, no DoS or scanning of third parties.
