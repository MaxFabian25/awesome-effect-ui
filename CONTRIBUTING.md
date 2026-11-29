# Contributing

Open a PR with one line in the matching section:

```
- [Name](url) - One sentence on what it does and what makes it worth studying.
```

- Alphabetical within a section.
- Link to public source. A website or demo can go in the description as a second link.
- The project must use `@effect/ui` (or one of its `@effect/ui-*` packages) in a way that matters to what it does. Say which snapshot or version it targets if that helps readers reproduce it.
- Plain descriptions: what it does and what's distinctive. No marketing language.

## The bar

This is a curated list, not an index of every repo that installs `@effect/ui`. An entry earns its slot when it does at least one of:

- Adds a distinct integration: a new rendering host, a deployment target, a component system, a bridge to another library or platform.
- Shows a reusable pattern that isn't already covered, such as a routing, data, SSR, testing, or state-sharing approach.
- Is the strongest example of its category, by craft, maintenance, or real-world use.

Skip it when:

- It's a variant of something already listed, such as another counter, todo app, or starter with nothing new.
- Effect UI is incidental rather than load-bearing.
- The repo is a stub, has no runnable code, or claims features it doesn't implement.

Effect UI is in public preview, so APIs change quickly. Entries that stop building against recent snapshots and go unmaintained may be removed.

## Listed?

If your project made the list, linking back helps people find the rest of the ecosystem. A badge works:

```markdown
[![Listed in awesome-effect-ui](https://img.shields.io/badge/listed%20in-awesome--effect--ui-blue)](https://github.com/checkfu/awesome-effect-ui)
```
