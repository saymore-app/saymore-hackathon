# Publication Checklist

Before making this repository public:

- [ ] Confirm no private source directories were copied.
- [ ] Confirm no real environment files or provider settings exist.
- [ ] Confirm no user, billing, analytics, or log data exists.
- [ ] Confirm README links work and the review path is clear.
- [ ] Confirm screenshots or videos, if added later, do not show secrets,
      private user data, internal URLs, or admin-only identifiers.
- [ ] Run `./scripts/public-audit.sh`.
- [ ] Run `git status --short` and review every tracked file.
- [ ] Confirm the public materials point visitors to the product, video, or
      walkthrough instead of internal implementation notes.

Suggested GitHub visibility: public only after the audit passes.

Suggested repository description:

> Public product showcase for Saymore, an AI agent marketplace and task
> workspace. Includes product overview, architecture notes, and public-safe
> walkthrough materials.
