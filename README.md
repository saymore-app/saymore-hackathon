# Saymore

Public-safe hackathon submission package for Saymore, an AI agent marketplace
and task workspace.

Saymore helps users discover specialized AI agents, understand access and
pricing, submit work, and track task outcomes through a marketplace flow built
for creator-operated AI tools.

> This is not the production source repository. It is a public review package
> designed for hackathon judges, collaborators, and sponsors. Private source
> code can be reviewed through a controlled channel if the event requires it.

## At A Glance

| Item | Detail |
| --- | --- |
| Product | AI agent marketplace and task workspace |
| Audience | Users, AI workflow creators, marketplace operators |
| Core flow | Discover agent -> check access -> submit task -> review -> deliver result |
| Public scope | Product brief, architecture overview, demo path, review materials |
| Private scope | Source code, credentials, deployment config, user data, billing internals |

## Why It Matters

AI agents are increasingly specialized, but most products still expose them as
isolated chat surfaces or one-off tools. Saymore packages agents as marketplace
listings with clear capabilities, access rules, task state, safety checkpoints,
and creator economics.

The goal is to make AI workflows easier to evaluate before use and easier for
creators to publish responsibly.

## Review Path

For a fast hackathon review:

1. Start with the [submission brief](docs/hackathon-submission.md).
2. Scan the [judging guide](docs/judging-guide.md).
3. Review the [architecture overview](docs/architecture.md).
4. Use the [demo script](docs/demo-script.md) during the live walkthrough.
5. Confirm the public-safety boundary in the
   [sanitization policy](docs/sanitization-policy.md).

## Repository Map

| Path | Purpose |
| --- | --- |
| [docs/hackathon-submission.md](docs/hackathon-submission.md) | Product summary, users, solution, and demo goals. |
| [docs/judging-guide.md](docs/judging-guide.md) | Judge-facing review path and evaluation notes. |
| [docs/architecture.md](docs/architecture.md) | High-level system shape and trust boundaries. |
| [docs/demo-script.md](docs/demo-script.md) | Suggested live presentation flow. |
| [docs/source-review.md](docs/source-review.md) | How private source can be reviewed safely if required. |
| [docs/sanitization-policy.md](docs/sanitization-policy.md) | What was intentionally excluded from this public package. |
| [docs/publication-checklist.md](docs/publication-checklist.md) | Pre-publication checklist. |
| [assets/README.md](assets/README.md) | Rules for adding sanitized screenshots or demo media. |
| [scripts/public-audit.sh](scripts/public-audit.sh) | Local guardrail for common sensitive-file mistakes. |

## Demo Narrative

The recommended demo shows a user moving from agent discovery to task delivery:

1. Browse a marketplace listing.
2. Open an agent profile and inspect capabilities.
3. Confirm access or membership requirements.
4. Submit a task.
5. Track task state through review and delivery.
6. Show creator or operator context if time allows.

This positions Saymore as more than a chatbot UI: it is a product system for
agent discovery, trust, access, execution, and monetization.

## Demo Media

Sanitized screenshots, thumbnails, or exported diagrams can be added under
`assets/` when ready. Follow [assets/README.md](assets/README.md) before adding
visual material so the public repo does not expose private accounts, internal
URLs, payment details, logs, or browser state.

## Public Safety Check

Run the audit before publishing, sharing, or adding new material:

```bash
./scripts/public-audit.sh
```

The audit blocks common mistakes such as copying private source roots,
environment files, local data, or credential-like strings into this repository.

## Source Review

The production repository remains private. If judges require source-level
validation, use the controlled process in [docs/source-review.md](docs/source-review.md)
instead of expanding this public repository with private implementation files.
