---
name: hod-devops-release
description: Use for CI/CD, build pipelines, Docker, environments, deployment, releases, rollback, env variables, monitoring and logging setup.
---
# DevOps and release

1. Read existing pipeline, Dockerfile, env files first. Change the smallest thing.
2. Build is reproducible: pinned versions, lockfile install, one command from a clean checkout.
3. Config via environment variables; commit only an example file. Never commit secrets; rotate any that leaked.
4. Pipeline order: install, lint, test, build, deploy. A failed step stops the rest.
5. Every release has a rollback: previous artifact kept, database migrations backward compatible for one version.
6. Deploy to staging first with a smoke check (health endpoint, one real request). Production only after that passes.
7. Logs are structured and carry a request id; a health endpoint reports dependencies (database, cache).
8. Ask before anything that touches production, deletes data, or spends money.
9. Verify: run the pipeline or build from a clean clone and show the result. Else NOT VERIFIED.
