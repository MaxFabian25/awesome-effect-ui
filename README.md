# Awesome Effect UI [![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

A curated list of packages, hosts, examples, tools, and guides for [Effect UI](https://github.com/Effect-TS/ui), the [Effect](https://effect.website/) frontend library.

Each component follows the Elm Architecture. Its model holds state, its update handles typed messages, and its view describes what to render. The runtime manages commands and subscriptions, and the same core supports different rendering hosts.

**Public preview.** As of November 29, 2026, upstream distributes `@effect/ui` as snapshots. Start with the [upstream quick start](https://github.com/Effect-TS/ui#quick-start) and read the [snapshot instructions](https://github.com/Effect-TS/ui#snapshots) for Effect v4 and matching package SHAs. For community projects, use the versions in the project's manifest and lockfile.

## Contents

- [Getting started](#getting-started) - Try the interactive tour or build your first component.
- [Official packages](#official-packages) - Core, components, DevTools, and platform hosts.
- [Upstream examples](#upstream-examples) - Runnable examples for common patterns.
- [Community libraries and hosts](#community-libraries-and-hosts) - Renderers, component systems, and integrations.
- [Community apps and references](#community-apps-and-references) - See how applications put the pieces together.
- [Guides and testing](#guides-and-testing) - Work through routing, SSR, hydration, and test patterns.
- [Contributing](#contributing) - Suggest a resource with evidence of its Effect UI integration.

## Getting started

- [Effect UI interactive tour](https://ui.effect.website/) - Official introduction with interactive examples. The [site source](https://github.com/Effect-TS/ui/tree/main/examples/launch) shows how the walkthrough is built.
- [VibeLang Effect UI starter](https://vibelang.sh/setup/effect-ui) - Scaffolds a VibeLang, Vite, and Vitest app with a command-driven counter and tests. The [domain search example](https://github.com/smithersai/vibelang/tree/main/examples/effect-ui-domains) shows a larger integration.

### Pick a starting point

| If you want to… | Start with |
| --- | --- |
| Learn the component lifecycle | [Interactive tour](https://ui.effect.website/) and the [Counter example](https://github.com/Effect-TS/ui/tree/main/examples/counter) |
| Build a browser app | [Vite quick start](https://github.com/Effect-TS/ui#start-a-new-app), then [Routing](https://github.com/Effect-TS/ui/tree/main/examples/routing) |
| Render on the server | [Domains](https://github.com/Effect-TS/ui/tree/main/examples/domains) and the [hydration guide](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/45_hydration.ts) |
| Build for mobile or the terminal | [Expo example](https://github.com/Effect-TS/ui/tree/main/examples/native) or [Snake TUI](https://github.com/Effect-TS/ui/tree/main/examples/snake-tui) |
| Test updates and interactions | [Stories, Scenes, and Plays](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/50_testing.ts) |

For a reproducible setup, pin the Effect v4 version and use the same snapshot commit for each `@effect/ui*` package. Enable TypeScript's `strict` and `exactOptionalPropertyTypes` settings. The [upstream requirements](https://github.com/Effect-TS/ui#requirements) explain why those settings affect inference.

## Official packages

- [`@effect/ui`](https://github.com/Effect-TS/ui/tree/main/packages/ui) - Host-independent runtime, DOM rendering through `@effect/ui/html`, routing, SSR, hydration, and testing.
- [`@effect/ui-devtools`](https://github.com/Effect-TS/ui/tree/main/packages/ui-devtools) - Message inspection and time travel, with a browser overlay and a headless mode.
- [`@effect/ui-kit`](https://github.com/Effect-TS/ui/tree/main/packages/ui-kit) - Unstyled components for Effect UI, including buttons, dialogs, and virtual lists.
- [`@effect/ui-native`](https://github.com/Effect-TS/ui/tree/main/packages/ui-native) - Native views through React Native Fabric, with documentation for Expo and React Native's New Architecture.
- [`@effect/ui-opentui`](https://github.com/Effect-TS/ui/tree/main/packages/ui-opentui) - OpenTUI host and terminal elements for Effect UI components.

## Upstream examples

### Web

- [Auth](https://github.com/Effect-TS/ui/tree/main/examples/auth) - Protect routes and manage a session through an Effect service.
- [Counter](https://github.com/Effect-TS/ui/tree/main/examples/counter) - Start with one component and a Story test.
- [Domains](https://github.com/Effect-TS/ui/tree/main/examples/domains) - Server-rendered domain search with a shared typed HTTP API.
- [Interrupting commands](https://github.com/Effect-TS/ui/tree/main/examples/interrupting-commands) - Inspect how concurrent uploads start and stop in DevTools.
- [Routing](https://github.com/Effect-TS/ui/tree/main/examples/routing) - Compose typed routes with lazy pages, queries, and navigation links.
- [Virtual list](https://github.com/Effect-TS/ui/tree/main/examples/virtual-list) - Explore the upstream kit's virtualized lists.

### Native and terminal

- [Native Expo example](https://github.com/Effect-TS/ui/tree/main/examples/native) - Two screens with native routing, controlled text input and list animations.
- [Snake TUI](https://github.com/Effect-TS/ui/tree/main/examples/snake-tui) - A terminal game using the OpenTUI host and headless DevTools.

## Community libraries and hosts

### Rendering hosts

- [Effect AppKit](https://github.com/tanvesh01/effect-appkit) - Runs components in JavaScriptCore and renders macOS AppKit controls. The [installation guide](https://github.com/tanvesh01/effect-appkit#install-in-your-macos-app) pins a compatible Effect UI snapshot.
- [effect-ui-three](https://github.com/filipfalcon/effect-ui-three) - Experimental Three.js host for describing a scene graph with Effect UI components.
- [NativeScript Effect UI](https://github.com/nstudio/ns-effect-ui) - Mounts HTML-style Effect UI views on native UIKit and Android views with MasonKit, and provides a dedicated NativeScript element vocabulary.

### Components, styling, and routing

- [Animus](https://github.com/codecaaron/animus/tree/main/packages/effect-ui) - Effect UI binding for a typed styling toolchain that extracts static CSS at build time.
- [effect-ui-dnd](https://github.com/Butch78/effect-ui-dnd) - Early headless drag and drop with sortable lists, pointer and keyboard input, and screen reader announcements.
- [Effect UI Route Tree](https://github.com/cill-i-am/effect-ui-route-tree) - Gives nested routes Effect scopes for guards, shared loaders, and resource cleanup.
- [Effect UI SDK bindings](https://github.com/boozedog/effect-ui-sdk) - Generates typed Effect UI bindings for UI SDK Web Components from their custom-elements manifest.
- [UI SDK for Effect UI](https://github.com/corpooo/ui-sdk-effect-ui) - Early source-only adapter for Vercel UI SDK core primitives, with browser fixtures for client rendering and hydration.
- [Weft](https://github.com/kndwin/weft) - Themeable, copy-in components built on `@effect/ui-kit`, with web and OpenTUI styling engines.

### Deployment and tooling

- [Alchemy Effect UI website integration](https://github.com/alchemy-run/alchemy/blob/main/packages/cloudflare/src/Website/EffectUI.ts) - Deploys an Effect UI site with Vite and supports server rendering on Cloudflare Workers. An [AWS integration](https://github.com/alchemy-run/alchemy/blob/main/packages/aws/src/Website/EffectUI.ts) is also available in the source.
- [thecasebook](https://github.com/ryanlanciaux/thecasebook) - Runs Effect UI testing cases in a Vite component gallery and captures screenshots for visual regression.

## Community apps and references

### Applications

- [blank](https://github.com/acoyfellow/blank) - Task board for parallel coding agents with an Effect UI frontend and a Cloudflare Durable Object backend.
- [Cheffect](https://github.com/tim-smart/cheffect-eui) - Effect UI implementation of a local-first recipe, meal planning, and grocery list app.
- [elianiva.com](https://github.com/elianiva/elianiva.com) - Personal site with prerendered Effect UI pages, Panda CSS, and an Effect Worker.
- [Hazel Chat web client](https://github.com/MapleTechLabs/hazel/tree/main/apps/web-foldkit) - A larger real-time chat client to study for shell composition and typed routing.
- [Stream Switcher](https://github.com/devinjameson/stream-switcher) - Embeds Effect UI in a Swift WKWebView and uses a shared streaming query for live OBS state.
- [Tango Video Search](https://github.com/rtzll/tango-video-search) - Search and filter tango performances in a server-rendered app that hydrates with Effect UI.

### Reference projects

- [effect-ui-playground](https://github.com/aldotestino/effect-ui-playground) - Shares one counter's state and update logic across browser, terminal, and native views.
- [effect-ui-ssr-lazy-routes](https://github.com/patroza/effect-ui-ssr-lazy-routes) - Demonstrates typed routes, per-route Vite chunks, localization, SSR, and hydration.
- [Silk UI showcase](https://github.com/silk-lang/SilkUI/tree/main/modules/js/examples/effect-ui-showcase) - Runs Effect UI components and the UI kit on Silk UI’s GPU-rendered tree, with commands, queries, and a message inspector.
- [Streamsy issue tracker](https://github.com/gingerhendrix/streamsy/tree/main/examples/issue-tracker-demo-effect-ui) - Runnable example of an experimental Effect UI sync adapter with live views and optimistic writes.

## Guides and testing

- [Component Party](https://github.com/matschik/component-party.dev/tree/main/content) - Side-by-side framework examples with Effect UI implementations for state, lifecycle, forms, and component composition. See the [click counter](https://github.com/matschik/component-party.dev/blob/main/content/2-templating/4-event-click/effectUi/Counter.ts) for one example.
- [Official Effect UI guide](https://github.com/Effect-TS/ui/blob/main/LLMS.md) - Worked examples that also ship as `AGENTS.md` in the corresponding package snapshot.
- [Testing with Stories, Scenes, and Plays](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/50_testing.ts) - A worked guide to testing updates, rendered behavior, and interactions.
- [Server rendering](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/40_server-rendering.ts) - Render an Effect UI component to HTML on the server.
- [Hydration](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/45_hydration.ts) - Reattach browser behavior to server-rendered markup.

## Contributing

Entries earn a place by offering a distinct integration or showing a pattern readers can reuse. Public source and first-party documentation are the basis for inclusion.

See the [contribution guidelines](CONTRIBUTING.md) for what qualifies and how to submit a resource. The README structure was inspired by [Awesome System One Models](https://github.com/andyrewlee/awesome-system-one).
