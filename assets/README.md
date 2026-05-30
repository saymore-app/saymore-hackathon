# Assets

Use this directory only for public-safe presentation material.

## Allowed

- Sanitized product screenshots from demo accounts.
- Demo video thumbnails with no private browser chrome or internal URLs.
- Exported architecture diagrams that match `docs/architecture.md`.
- Public logos or brand assets created specifically for the hackathon package.

## Not Allowed

- Screenshots showing user emails, payment data, tokens, private logs, admin
  identifiers, internal URLs, or provider dashboards.
- Local filesystem paths that reveal private machine details.
- Raw exports from production analytics, billing, or observability tools.
- Source code screenshots unless they are intentionally redacted for a private
  review channel.

## Screenshot Checklist

Before adding an image:

- [ ] Use a demo account.
- [ ] Remove or blur personal data.
- [ ] Remove browser extensions and private bookmarks.
- [ ] Crop terminal output, internal URLs, and admin-only identifiers.
- [ ] Re-run `./scripts/public-audit.sh`.
