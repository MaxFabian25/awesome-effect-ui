# Awesome Effect UI [![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

A curated list of packages, hosts, examples, tools, and guides for [Effect UI](https://github.com/Effect-TS/ui), the [Effect](https://effect.website/) frontend library.

Each component is its own Elm Architecture program. A Schema-defined model holds its state, a pure update handles typed messages, and a view describes what to render. The runtime runs commands and subscriptions, `Query` handles data fetching, and Layers provide services. The same core renders to the DOM, server HTML, terminals, and React Native.

**Public preview.** As of November 29, 2026, upstream publishes every package as [pkg.pr.new snapshots](https://pkg.pr.new/~/Effect-TS/ui) and none are on npm. Start with the [upstream quick start](https://github.com/Effect-TS/ui#quick-start) and read the [snapshot instructions](https://github.com/Effect-TS/ui#snapshots) for Effect v4 and matching package SHAs. For community projects, use the versions in the project's manifest and lockfile.

## Contents

- [Getting started](#getting-started) - Read the launch page and pick a starting point.
- [Official packages](#official-packages) - Core, components, DevTools, and platform hosts.
- [Upstream examples](#upstream-examples) - Runnable examples for common patterns.
- [Community libraries and hosts](#community-libraries-and-hosts) - Renderers, component systems, and integrations.
- [Community apps and references](#community-apps-and-references) - See how applications put the pieces together.
- [Guides and testing](#guides-and-testing) - Work through forms, state, SSR, hydration, and test patterns.
- [Background](#background) - The Elm and Foldkit ideas Effect UI builds on, and how it started.

## Getting started

- [Introducing Effect UI](https://ui.effect.website/) - Official launch page with live component demos, the DevTools overlay running on the page, and benchmark results. The [site source](https://github.com/Effect-TS/ui/tree/main/examples/launch) is an Effect UI app prerendered from Markdown with `HtmlServerVite`.

### Pick a starting point

| If you want to…               | Start with                                                               |
| ----------------------------- | ------------------------------------------------------------------------ |
| Learn the component lifecycle | The launch page, then the Counter and Counters examples                  |
| Build a browser app           | The upstream "Start a new app" steps, then the Routing and Auth examples |
| Render on the server          | The Domains example, then the server rendering and hydration guides      |
| Build for mobile              | `@effect/ui-native` and the Native Expo example                          |
| Build for the terminal        | The OpenTUI guide, then the Snake TUI example                            |
| Test updates and interactions | The Stories, Scenes, and Plays guide                                     |
| Understand the design         | The Background section                                                   |

To create an app, follow upstream's [Start a new app](https://github.com/Effect-TS/ui#start-a-new-app) steps. For a reproducible setup, pin the Effect v4 version and use the same snapshot commit for each `@effect/ui*` package. Enable TypeScript's `strict` and `exactOptionalPropertyTypes` settings. The [upstream requirements](https://github.com/Effect-TS/ui#requirements) explain why those settings affect inference. Use Effect 4.1.6 or later, since that is the `@effect/ui-kit` peer range. The OpenTUI host needs Node 26.4+ with `--experimental-ffi` or Bun 1.3.14+, and the native host needs React Native 0.88+ on the New Architecture with Hermes.

## Official packages

- [`@effect/ui`](https://github.com/Effect-TS/ui/tree/main/packages/ui) - Host-independent core with typed routing and `Query`, DOM rendering, server rendering, and hydration through `@effect/ui/html`, a Vite plugin for SSR and prerendering, and Story, Scene, and Play test harnesses.
- [`@effect/ui-devtools`](https://github.com/Effect-TS/ui/tree/main/packages/ui-devtools) - In-page inspector with a message timeline, element picker, and time travel, a local MCP server that lets coding agents read state and optionally dispatch messages, experimental WebMCP tools, and `DevToolsHeadless` for terminal apps.
- [`@effect/ui-kit`](https://github.com/Effect-TS/ui/tree/main/packages/ui-kit) - Unstyled components that handle behavior, keyboard focus, and ARIA while you write the markup, covering Base UI's set plus `Calendar`, `DatePicker`, `FileDrop`, `SortableList`, and `VirtualList`.
- [`@effect/ui-native`](https://github.com/Effect-TS/ui/tree/main/packages/ui-native) - Renders native views through React Native's Fabric without React, in Expo or any React Native 0.88+ app on the New Architecture, with native routing, deep links, and device APIs.
- [`@effect/ui-opentui`](https://github.com/Effect-TS/ui/tree/main/packages/ui-opentui) - OpenTUI host and terminal element vocabulary, with global key shortcuts, ref Commands, and test harnesses.

## Upstream examples

### Web

- [Auth](https://github.com/Effect-TS/ui/tree/main/examples/auth) - Splits routes into logged-in and logged-out sets and stores the session in `localStorage` through a `SessionStore` service and Commands.
- [Canvas art](https://github.com/Effect-TS/ui/tree/main/examples/canvas-art) - Draws bouncing balls as `Canvas` shapes derived from the model and advances them with an animation-frame subscription.
- [Counter](https://github.com/Effect-TS/ui/tree/main/examples/counter) - The quick start counter with kit buttons, a `Head` title, a Story test, and `Case` states for the DevTools workbench.
- [Counters](https://github.com/Effect-TS/ui/tree/main/examples/counters) - A parent that holds only a list of ids and renders a keyed child `Counter` for each one, so every child keeps its own count.
- [Domains](https://github.com/Effect-TS/ui/tree/main/examples/domains) - Port of Foldkit's domain search that renders on the server with `HtmlServerVite`, hydrates in the browser, and calls the same `HttpApi` definition the server implements.
- [Interrupting commands](https://github.com/Effect-TS/ui/tree/main/examples/interrupting-commands) - Cancels concurrent uploads one at a time or all at once with `Command.interrupt`, and shows how each run ended in DevTools.
- [Routing](https://github.com/Effect-TS/ui/tree/main/examples/routing) - Typed routes with Schema path and search params, a lazy-loaded page, a `Query`, and kit `NavigationLinks`.
- [Virtual list](https://github.com/Effect-TS/ui/tree/main/examples/virtual-list) - One demo page per `VirtualList` feature, including a chat that loads older messages, a 10,000-row table with a sticky header, a responsive grid, and 100,000 measured rows.
- [Web components](https://github.com/Effect-TS/ui/tree/main/examples/web-components) - A QR code designer that binds Shoelace and vanilla-colorful elements with `Html.customElement`, typing their properties and events with Schema.

### Native and terminal

- [Native Expo example](https://github.com/Effect-TS/ui/tree/main/examples/native) - Two `NativeRouter` screens with slide transitions, an `effect-ui://` deep link, a controlled input, and a list whose rows fade in with `LayoutAnimation`. The README's build steps target Android.
- [Snake TUI](https://github.com/Effect-TS/ui/tree/main/examples/snake-tui) - Terminal port of the web Snake game that reuses its domain modules, runs on the OpenTUI host under Node or Bun, and streams its message log to the DevTools browser page.

## Community libraries and hosts

### Rendering hosts


- [Effect AppKit](https://github.com/tanvesh01/effect-appkit) - Runs components in JavaScriptCore and renders them as native macOS AppKit controls, embeddable in AppKit or SwiftUI, with no web view. Published to npm and SwiftPM, and connects to the official DevTools and its MCP server in debug builds.
- [effect-ui-emacs](https://github.com/joshkoshbgosh/effect-ui-emacs) - Renders Effect UI components into Emacs buffers, mode lines, and child frames over an NDJSON protocol, with an Emacs version of the UI kit.
- [effect-ui-three](https://github.com/filipfalcon/effect-ui-three) - Experimental Three.js host that renders components as a scene graph, with raycast pointer events, a per-frame loop, WebGL and WebGPU output, and tests that need no GPU.
- [Folio Kanban](https://github.com/igouss/folio-kanban-tea) - One Kanban app rendered through hosts for the DOM, Zed's GPUI desktop toolkit, and Android Fabric, with fake hosts for tests.
- [NativeScript Effect UI](https://github.com/nstudio/ns-effect-ui) - Mounts unmodified `Html.component` views and `@effect/ui-kit` components on native iOS and Android views through MasonKit, adds macOS, Windows, and Linux desktop hosts, and provides a typed NativeScript element vocabulary. Published to npm.
- [Silk UI](https://github.com/silk-lang/SilkUI/tree/main/modules/js/examples/effect-ui-showcase) - GPU-rendered native runtime whose DOM globals run Effect UI's browser host and the UI kit unchanged. The showcase builds a live message inspector by providing its own `MessageLog` layer.

### Components, styling, and routing

- [Animus](https://github.com/codecaaron/animus/tree/main/packages/effect-ui) - Effect UI binding for Animus, a typed style builder with variants, states, and theme tokens whose Vite plugin extracts static CSS at build time. Its `composeKit` styles `@effect/ui-kit` parts.
- [Effect UI Route Tree](https://github.com/cill-i-am/effect-ui-route-tree) - Gives nested routes Effect scopes for guards, shared loaders, and resource cleanup.
- [Effect UI SDK bindings](https://github.com/boozedog/effect-ui-sdk) - Typed bindings for the web components of Vercel's [UI SDK](https://ui-sdk.dev), generated from its custom-elements manifest, with a live catalog and an optional DaisyUI theme.
- [effect-ui-dnd](https://github.com/Butch78/effect-ui-dnd) - Early headless drag and drop for sortable lists and multi-column boards, with pointer, touch, and keyboard input, auto-scroll, and screen reader announcements.
- [effectcn](https://www.effectcn.com/) - 46 copy-in components that wrap `@effect/ui-kit` with Tailwind CSS v4 classes, plus sixteen themes with light and dark modes. There is no package to install: each component page shows the file to copy.
- [shadcn-effect](https://github.com/rayli09/shadcn-effect) - Port of shadcn/ui to Effect UI and the UI kit, installable from a shadcn registry with `shadcn add`, with class strings checked against upstream.
- [ui-sdk-effect-ui](https://github.com/corpooo/ui-sdk-effect-ui) - Early headless components built on Vercel's UI SDK core primitives rather than its web components, verified by UI SDK's own browser specs in client-rendered and hydrated modes. Covers Toggle, Button, Separator, and Tabs.
- [Weft](https://github.com/kndwin/weft) - Themeable copy-in components built on `@effect/ui-kit`, whose style recipes compile to static CSS for the web and also render with OpenTUI and `@effect/ui-native`. Includes a CLI, starter themes, and the Loom component playground.

### Integrations and tooling

- [Astro Effect UI](https://github.com/opsydyn/fold-kit-experiments/tree/main/packages/astro-effect-ui) - Astro renderer that server-renders Effect UI components or hydrates them as islands on a schedule you choose. Published to npm.
- [Alchemy `Website.EffectUI`](https://github.com/alchemy-run/alchemy/blob/main/website/src/content/docs/cloudflare/frontend/effect-ui.mdx) - Infrastructure-as-code resource that builds an Effect UI Vite app and deploys it browser-only, prerendered, or server-rendered on Cloudflare Workers, AWS, GCP, Fly, Hetzner, Railway, DigitalOcean, Neon, or Prisma.
- [effect-ui-agent](https://github.com/MaxFabian25/effect-ui-agent) - Lets in-app assistants and WebMCP browser agents read component state and run allow-listed, Schema-validated actions with confirmation gates, alongside the official DevTools.
- [OpenComponents Effect UI template](https://github.com/opencomponents/vite-templates/tree/main/packages/create-oc/templates/esm.effect) - Official `create-oc` template for server-rendered Effect UI micro frontends, with snapshot tests.
- [purescript-effect](https://github.com/fahmiirsyadk/purescript-effect) - PureScript bindings for Effect 4 whose `ui` package binds Effect UI components, element builders, routes, and `Head`.
- [thecasebook](https://github.com/ryanlanciaux/thecasebook) - Vite component gallery for Effect UI `Case` definitions, with Schema-derived prop controls, Model and message log panels with replay, and a CLI and MCP server that render cases to PNGs for visual regression.
- [VibeLang Effect UI template](https://github.com/smithersai/vibelang/tree/main/templates/effect-ui) - Starter for writing Effect UI components in VibeLang, a language that compiles to Effect TypeScript, with an async command counter and Story and HtmlScene tests. The [playground](https://vibelang.sh/play) runs Effect UI presets in the browser.

## Community apps and references

### Applications

- [blank](https://github.com/acoyfellow/blank) - Task board for parallel coding agents backed by a Cloudflare Durable Object. The client shares Schema types with the Worker and turns its WebSocket event log into a reconnecting subscription.
- [Cheffect](https://github.com/tim-smart/cheffect-eui) - Local-first recipe, meal planning, and grocery app. Its stream queries read from an Effect EventLog in IndexedDB, so local writes and end-to-end encrypted sync show up without refetching.
- [Claptraps](https://github.com/eersnington/rivet-claptrap) - Background AI agents on Effect Cluster and Rivet Actors, with an Effect UI client that streams each step and lets you steer a run.
- [elianiva.com](https://github.com/elianiva/elianiva.com) - Personal site prerendered with Effect UI, with a custom islands layer that hydrates each interactive component on its own when it is visible or idle. Uses Panda CSS and an Effect API Worker deployed with Alchemy.
- [Hazel Chat](https://github.com/MapleTechLabs/hazel/tree/main/apps/web-foldkit) - Production real-time chat client with typed routing and shell composition. The directory name predates its move from Foldkit to Effect UI. Its screens are shared with an iOS app that runs Effect UI in JavaScriptCore on a custom native host.
- [Munch Manor](https://github.com/Tanner-Scadden/munch-manor) - Pixel-art zombie shooter with seeded replays, server-run four-player co-op, and Cloudflare deployment, tested across hundreds of test files.
- [Quorum](https://github.com/elianiva/quorum) - Systems design game that mounts a WebGL board inside Effect UI components and turns its events into messages with `Mount.makeStream`, with Play and Scene tests.
- [Stream Switcher](https://github.com/devinjameson/stream-switcher) - macOS OBS scene switcher that runs Effect UI in a Swift WKWebView. Live OBS state is one shared stream query, and Play tests run the real WebSocket client against a fake OBS server.
- [Tango Video Search](https://github.com/rtzll/tango-video-search) - Faceted search over tango performance videos, server-rendered on Cloudflare Workers and hydrated in the browser. The same query services read D1 on the server and fetch from the API in the browser.

### Reference projects

- [effect-ui-playground](https://github.com/aldotestino/effect-ui-playground) - Defines one counter's model and update in a host-free package, then adds browser, OpenTUI, and React Native views that all report to one DevTools server.
- [effect-ui-crossfilter](https://github.com/willium/effect-ui-crossfilter) - Crossfilters a million flights with DuckDB-WASM and Vega-Lite, using the query cache to drop or interrupt superseded queries.
- [effect-ui-ssr-lazy-routes](https://github.com/patroza/effect-ui-ssr-lazy-routes) - SSR and hydration reference with lazy route chunks, a separate RPC client for each page, lazy locale catalogs, and a script that checks what ends up in each bundle.
- [Optio](https://github.com/mariusom/optio) - Time-study app that moved from Foldkit and LiveStore to Effect UI and an IndexedDB event log. The [migration PR](https://github.com/mariusom/optio/pull/38) shows the full diff.
- [repo-dive Effect UI dashboard](https://github.com/kachkaev/repo-dive/tree/main/dashboard-effect-ui) - Port of a React dashboard that keeps the same markup, classes, and interactions, with a checklist for carrying React changes over.
- [Streamsy issue tracker](https://github.com/gingerhendrix/streamsy/tree/main/examples/issue-tracker-demo-effect-ui) - Example for an unreleased adapter that wraps a sync engine as Effect UI query and command services. Optimistic writes settle when the local replica reaches the server's confirmed offset.

## Guides and testing

- [Component Party](https://github.com/matschik/component-party.dev/tree/main/content) - Effect UI versions of all 22 Component Party snippets, covering state, templating, lifecycle, composition, forms, and data fetching. The site shows them [side by side with React](https://component-party.dev/compare/react-vs-effectUi/) and other frameworks.
- [Custom elements](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/24_custom-elements.ts) - Use third-party web components with typed properties and events, and publish an Effect UI component as a web component with `BrowserHost.defineElement`.
- [Hydration](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/45_hydration.ts) - Reattach browser behavior to server-rendered markup with `HtmlHydrate`.
- [Official Effect UI guide](https://github.com/Effect-TS/ui/blob/main/LLMS.md) - The written guide to components, Commands, queries, shared state, and code splitting, with links to worked examples. `@effect/ui` ships it as `node_modules/@effect/ui/AGENTS.md`.
- [Search, filters, and pagination in the URL](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/35_url-state.ts) - Keep search text, sort order, and page number in the route with `Router.patchSearch`, so links and reloads show the same results.
- [Server rendering](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/40_server-rendering.ts) - Serve a routed app's pages with `layerHttp` next to a JSON API, with a deadline for server-side data and serialized state for the client.
- [Terminal apps with OpenTUI](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/60_opentui.ts) - Build a terminal app with the OpenTUI vocabulary, global key shortcuts, controlled inputs, and both FFI-free and frame-rendered tests.
- [Testing with Stories, Scenes, and Plays](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/50_testing.ts) - A worked guide to testing updates, rendered behavior, and interactions, plus `Case` states and a server-render-then-hydrate test.
- [Validating forms](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/26_forms.ts) - A sign-up form built with `Validation`, including a cross-field rule, a debounced username check, and server errors. The guide's [Forms section](https://github.com/Effect-TS/ui/blob/main/LLMS.md#forms) explains when each field shows its result.
- [Who owns the state](https://github.com/Effect-TS/ui/blob/main/LLMS.md#who-owns-the-state) - When to use props, the model, events, or shared state, with a table of which channel carries a value in each direction. The [worked example](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/27_state-ownership.ts) compares a controlled modal, a workflow started by mounting, and a provider.

## Background

Effect UI takes the Elm Architecture from Elm and its Effect lineage from Foldkit. One difference matters most: Elm and Foldkit 0.x run the whole app as a single program, while Effect UI makes each component its own program whose messages re-render only that component.

- [Commands and Subscriptions](https://github.com/evancz/guide.elm-lang.org/blob/master/book/effects/README.md) - How Elm describes side effects as values that the runtime performs, the idea behind Effect UI's Commands and Subscriptions.
- [Foldkit](https://github.com/foldkit/foldkit) - Elm Architecture framework for Effect with one Model for the whole app. Effect UI continues it, and the [announcement](https://foldkit.dev/blog/foldkit-joins-effect) says Foldkit 0.x apps will get an upgrade path rather than a rewrite.
- [Making Impossible States Impossible](https://www.youtube.com/watch?v=IcgmSRJHu_8) - Richard Feldman's elm-conf talk on modeling state with types so invalid combinations can't be represented, which carries over directly to Schema models and tagged messages.
- [Original `effect/ui` proposal](https://github.com/Effect-TS/effect/pull/10483) - Tim Smart's pull request that first proposed a Layer-composed frontend framework inside the Effect monorepo, before the work moved to its own repository.
- [Structure](https://github.com/evancz/guide.elm-lang.org/blob/master/book/webapps/structure.md) - Evan Czaplicki's case against splitting Elm apps into components. Read it to understand the trade-off Effect UI makes by doing exactly that.
- [The Elm Architecture](https://github.com/evancz/guide.elm-lang.org/blob/master/book/architecture/README.md) - The Elm guide's introduction to Model, View, and Update, the pattern every Effect UI component follows.

## Contributing

Entries earn a place by offering a distinct integration or showing a pattern readers can reuse. Public source and first-party documentation are the basis for inclusion.

See the [contribution guidelines](CONTRIBUTING.md) for what qualifies and how to submit a resource. The README structure was inspired by [Awesome System One Models](https://github.com/andyrewlee/awesome-system-one).
