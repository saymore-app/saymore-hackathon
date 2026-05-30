# Saymore Hackathon Public Submission

This repository is the public review package for Saymore. It is intentionally
documentation-only: the production source code, deployment configuration,
credentials, private implementation details, and user data are not included.

## What Saymore Is

Saymore is an AI agent marketplace and task workspace. It helps users discover
specialized agents, understand access and pricing, submit tasks, and review
results through a product flow designed for creator-built AI tools.

The private implementation uses a web frontend, a core API service, billing and
entitlement logic, task lifecycle controls, safety review checkpoints, and
creator-facing marketplace operations. This public package focuses on the
problem, architecture, demo path, and evaluation material without exposing the
implementation.

## Public Repo Contents

| Path | Purpose |
| --- | --- |
| `docs/hackathon-submission.md` | Product summary, target users, and judging notes. |
| `docs/architecture.md` | High-level architecture and trust boundaries. |
| `docs/demo-script.md` | Suggested live demo flow for hackathon review. |
| `docs/sanitization-policy.md` | What was intentionally omitted and why. |
| `docs/publication-checklist.md` | Checklist before making the repo public. |
| `scripts/public-audit.sh` | Local guardrail that checks for common sensitive files and source roots. |

## What Is Not Included

- Production application source code.
- Private API handlers, domain services, database models, migrations, or tests.
- Real environment files, credentials, keys, tokens, provider settings, or
  deployment configuration.
- User data, payment data, private logs, analytics exports, or local runtime
  artifacts.
- Internal planning documents that reveal proprietary implementation details.

## How To Review

1. Read `docs/hackathon-submission.md` for the product pitch and judging angle.
2. Read `docs/architecture.md` for the system shape and risk boundaries.
3. Use `docs/demo-script.md` during the live presentation.
4. Run the public safety audit:

   ```bash
   ./scripts/public-audit.sh
   ```

## Source Availability

The production repository remains private. For hackathon judging, source access
can be provided separately through a controlled review channel if required by
the event rules.
