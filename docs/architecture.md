# Architecture Overview

This document describes the public architecture shape only. It avoids private
implementation details, internal package names, source code, database schema,
provider configuration, and deployment topology.

## System Shape

```mermaid
flowchart LR
  U["User"] --> W["Web Experience"]
  C["Creator"] --> W
  W --> A["Core API"]
  A --> M["Marketplace Domain"]
  A --> T["Task Lifecycle"]
  A --> B["Billing and Entitlements"]
  A --> S["Safety Review"]
  A --> O["Operational Observability"]
  T --> R["Agent Runtime Boundary"]
```

## Primary Areas

| Area | Responsibility |
| --- | --- |
| Web experience | Marketplace browsing, profile surfaces, account flows, and task entry points. |
| Core API | Authenticated product workflows, policy checks, task state transitions, and service orchestration. |
| Marketplace domain | Agent listings, discovery metadata, creator context, and access rules. |
| Billing and entitlements | Membership state, paid access, credit-oriented product rules, and settlement boundaries. |
| Task lifecycle | Submission, validation, review, execution boundary, delivery, and post-run status. |
| Safety review | Input and output review checkpoints for marketplace trust. |
| Observability | Operational visibility for failures, exceptions, and marketplace health. |

## Trust Boundaries

- Public clients do not directly access persistence.
- Sensitive provider credentials remain outside the public repository.
- Billing, auth, wallet, and user-data logic stay private and require controlled
  review.
- Runtime integrations are treated as boundaries, not public implementation
  details.

## Public-Safe Abstraction

This public repository preserves the design intent:

- A marketplace product model.
- A task lifecycle that can be demonstrated end to end.
- Explicit controls for access, safety, and monetization.
- Separation between user experience, API orchestration, and runtime execution.

It intentionally does not include implementation mechanics that would reveal
private source, production configuration, data models, or integration strategy.
