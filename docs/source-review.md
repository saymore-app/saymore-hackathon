# Controlled Source Review

The production Saymore repository is private. This public repository should not
be expanded with implementation source, deployment files, provider settings, or
runtime data.

## When To Use This Process

Use controlled source review if a hackathon judge, sponsor, or technical
reviewer needs evidence that the product is implemented beyond the public
documentation package.

## Review Options

| Option | Best For | Notes |
| --- | --- | --- |
| Private repository invitation | Deep technical review | Grant least-privilege, time-limited access where possible. |
| Recorded code walkthrough | Async review | Show architecture and selected files without exposing credentials. |
| Live screen share | Interactive Q&A | Use a clean local environment and demo account. |
| Redacted diff export | Focused verification | Include only files relevant to the judged feature. |
| Commit hash attestation | Build provenance | Pair with private review access or a live walkthrough. |

## Review Boundaries

Do not share:

- Environment files or provider credentials.
- Production deployment configuration.
- User data, billing data, analytics exports, logs, or local database dumps.
- Private keys, wallet material, signing credentials, or webhook secrets.
- Internal documents unrelated to the hackathon submission.

## Suggested Reviewer Note

> The public repository is intentionally documentation-only. Source review is
> available through a controlled private channel to protect credentials, user
> data, deployment details, and proprietary implementation internals.
