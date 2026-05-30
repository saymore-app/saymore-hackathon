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

## Request Lifecycle

```mermaid
sequenceDiagram
  actor User
  participant Web as Web Experience
  participant API as Core API
  participant Access as Access Policy
  participant Review as Safety Review
  participant Runtime as Agent Runtime Boundary

  User->>Web: Select agent and submit task
  Web->>API: Send authenticated task request
  API->>Access: Check plan, credits, and agent rules
  Access-->>API: Allow, block, or request action
  API->>Review: Validate task input
  Review-->>API: Approved or rejected
  API->>Runtime: Dispatch approved task
  Runtime-->>API: Return result or exception
  API->>Review: Review output before delivery
  API-->>Web: Deliver status and result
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

## Design Principles

- Keep marketplace discovery separate from task execution.
- Make access and pricing visible before users submit meaningful work.
- Treat task state as a first-class product surface.
- Put input and output review around execution boundaries.
- Keep integrations behind service boundaries instead of exposing provider
  details to the client.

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
