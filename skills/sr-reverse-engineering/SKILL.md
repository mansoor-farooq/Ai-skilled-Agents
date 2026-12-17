---
name: sr-reverse-engineering
description: Use when the user wants to understand how an existing app, site, API, protocol or binary works so they can build their own version, or to recover knowledge about code they own or are authorized to analyze. Produces a verified behavior spec, then a clean implementation in our own code.
---

# Reverse engineering playbook (observe, specify, rebuild)

Scope: open-source code, software the user owns, public web behavior, public APIs, interoperability, and authorized security work. Out of scope: bypassing license checks, DRM or paywalls, malware, stealing credentials or data, and copying proprietary source or assets.

## Method
1. **Define the question.** What exactly should be learned: a screen layout, a user flow, an API contract, a data model, an algorithm, a file format?
2. **Observe, with evidence.** Pick the right lens and record what you see, never guess:
   - Web UI: DOM/CSS inspection, computed styles, screenshots per state (empty, loading, error, filled), responsive breakpoints, keyboard and accessibility behavior.
   - Flow: step-by-step journey with every branch (success, validation error, permission denied).
   - API: network requests (HAR), methods, paths, params, auth shape, status codes, error bodies, pagination, rate limits. Build an OpenAPI sketch from what is observed.
   - Data model: infer entities, relations and constraints from API payloads and UI forms; mark each as observed or inferred.
   - Open-source code: read entry points, trace one request end to end, list modules and dependencies.
   - Files/protocols (own or documented): inspect with hex/strings, compare samples, write a format spec.
3. **Write the behavior spec.** Short doc: purpose, flows, screens, data model, API contract, edge cases, unknowns. Mark every item `OBSERVED` or `INFERRED`. Unknowns stay unknown.
4. **Rebuild in our own code (clean-room style).** Implement from the spec, not by copying source. Use the user's stack, current non-deprecated APIs, and their own styling, naming and branding. Layout and flow patterns are fine to emulate; logos, copy text, images and proprietary code are not.
5. **Prove it matches.** Compare the rebuild against the observations: screenshots side by side, API responses against the captured contract, flow walkthrough. Report matches, differences and what remains unverified. Do not say "works like the original" without this comparison.

## Output format
`Spec` (OBSERVED/INFERRED) -> `Implementation plan (2 different approaches if design is open)` -> `Build` -> `Match report` -> `Not verified`.

## Honesty
If a behavior could not be observed (server-side logic, hidden rules), say it was inferred or unknown. Never present guesses as the original's behavior.
