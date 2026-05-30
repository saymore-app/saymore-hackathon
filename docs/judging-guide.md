# Judging Guide

This guide helps reviewers evaluate Saymore quickly without needing direct
access to the private production repository.

## Suggested Review Order

| Time | Review Step | What To Look For |
| --- | --- | --- |
| 1 minute | Read the README | Product category, public/private boundary, and demo path. |
| 2 minutes | Read the submission brief | Problem clarity, user value, and solution focus. |
| 2 minutes | Review architecture | Separation of marketplace, task lifecycle, access, and safety concerns. |
| 5 minutes | Watch or follow the demo | End-to-end flow from discovery to task result. |
| Optional | Request source review | Use a private channel if event rules require implementation proof. |

## Evaluation Lens

| Criterion | Evidence In This Package |
| --- | --- |
| Product clarity | `docs/hackathon-submission.md` explains the user problem and solution. |
| Technical design | `docs/architecture.md` shows the major systems and trust boundaries. |
| Demo readiness | `docs/demo-script.md` gives a repeatable walkthrough. |
| Responsible disclosure | `docs/sanitization-policy.md` and `scripts/public-audit.sh` define the public boundary. |
| Source availability | `docs/source-review.md` describes controlled review options. |

## What To Evaluate

- Whether the marketplace model makes agent discovery and comparison easier.
- Whether access, pricing, and task state are understandable before and during
  execution.
- Whether safety review is part of the workflow rather than an afterthought.
- Whether the creator path is credible for publishing and monetizing agents.
- Whether the system boundaries are reasonable for a real product.

## What Not To Infer

This repository intentionally does not include production source code. Do not
interpret the absence of implementation files as the absence of an
implementation. The public package exists to avoid exposing credentials, user
data, deployment details, and proprietary internals in an open repository.
