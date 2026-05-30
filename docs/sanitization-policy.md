# Sanitization Policy

This public repository is designed to be safe for open publication.

## Included

- High-level product description.
- Public-safe architecture overview.
- Product overview and showcase notes.
- Publication checklist.
- A local audit script for common sensitive-file mistakes.

## Excluded

- Application source code.
- Tests, private scripts, and implementation helpers.
- Database models, migrations, seed data, and persistence code.
- Environment files and deployment configuration.
- Provider credentials, API tokens, keys, webhooks, and secrets.
- User data, billing data, analytics exports, logs, and local runtime artifacts.
- Internal issue briefs, private rollout plans, and implementation playbooks.

## Rules For Future Updates

- Do not copy directories named `apps`, `services`, `deploy`, `tools`, `tmp`,
  `.local`, `.next`, `node_modules`, `pg`, `redis`, or `nats` into this repo.
- Do not add files named `.env`, `.env.local`, `.env.production`, `users.tsv`,
  or any credential-bearing file.
- Do not paste snippets from private handlers, services, repositories, database
  models, migration files, tests, or deployment templates.
- Keep diagrams and examples at product or architecture level.
- Put screenshots, thumbnails, and public diagrams in `assets/` only after
  confirming they do not expose private users, credentials, logs, internal URLs,
  or local file paths.
- Run `./scripts/public-audit.sh` before publishing or pushing changes.

## Review Boundary

If an event requires private source review, provide source through a controlled
private channel. Do not loosen this public repo's sanitization boundary to meet
a source-review requirement.
