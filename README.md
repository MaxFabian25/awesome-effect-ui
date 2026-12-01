# Awesome Effect UI [![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

A curated list of resources for [Effect UI](https://github.com/Effect-TS/ui), the [Effect](https://effect.website/) frontend library. Each component is its own Elm Architecture program, and one core renders to the DOM, server, terminal, and native.

Effect UI is in public preview: packages install from [pkg.pr.new snapshots](https://pkg.pr.new/~/Effect-TS/ui), not npm.

## Contents

- [Start here](#start-here)
- [Official packages](#official-packages)
- [Guides](#guides)
- [Examples](#examples)
- [Apps](#apps)
- [Libraries](#libraries)
- [Tools](#tools)
- [Background](#background)

## Start here

- [Introducing Effect UI](https://ui.effect.website/) - Launch page with live demos and the DevTools overlay.
- [Quick start](https://github.com/Effect-TS/ui#quick-start) - A first component, plus the snapshot install and required TypeScript settings.
- [Official guide](https://github.com/Effect-TS/ui/blob/main/LLMS.md) - The full written guide, also shipped in the package as `AGENTS.md`.
- [Component Party](https://github.com/matschik/component-party.dev/tree/main/content) - Effect UI snippets side by side with React and other frameworks.

## Official packages

- [`@effect/ui`](https://github.com/Effect-TS/ui/tree/main/packages/ui) - Core runtime with DOM rendering, routing, queries, SSR, hydration, and test harnesses.
- [`@effect/ui-devtools`](https://github.com/Effect-TS/ui/tree/main/packages/ui-devtools) - Message timeline, time travel, and an MCP server for coding agents.
- [`@effect/ui-kit`](https://github.com/Effect-TS/ui/tree/main/packages/ui-kit) - Unstyled components that handle behavior, focus, and ARIA.
- [`@effect/ui-native`](https://github.com/Effect-TS/ui/tree/main/packages/ui-native) - Native views through React Native's Fabric, without React.
- [`@effect/ui-opentui`](https://github.com/Effect-TS/ui/tree/main/packages/ui-opentui) - Terminal host and element vocabulary for OpenTUI.

## Guides

- [Custom elements](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/24_custom-elements.ts) - Use third-party web components with typed props, or publish components as web components.
- [Forms](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/26_forms.ts) - Validation with cross-field rules, debounced async checks, and server errors.
- [Hydration](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/45_hydration.ts) - Reattach browser behavior to server-rendered markup.
- [Server rendering](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/40_server-rendering.ts) - Serve routed pages next to a JSON API, with serialized state for the client.
- [State ownership](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/27_state-ownership.ts) - When to use props, the model, events, or shared state.
- [Terminal apps](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/60_opentui.ts) - Build and test OpenTUI apps with key shortcuts and controlled inputs.
- [Testing](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/50_testing.ts) - Stories for updates, Scenes for rendering, and Plays for interactions.
- [URL state](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/35_url-state.ts) - Keep search, filters, and pagination in the route so links and reloads match.

## Examples

### Official

- [Auth](https://github.com/Effect-TS/ui/tree/main/examples/auth) - Logged-in and logged-out routes with a session service.
- [Canvas art](https://github.com/Effect-TS/ui/tree/main/examples/canvas-art) - Canvas shapes derived from the model, animated by a frame subscription.
- [Counter](https://github.com/Effect-TS/ui/tree/main/examples/counter) - The quick start with kit buttons, a Story test, and DevTools cases.
- [Counters](https://github.com/Effect-TS/ui/tree/main/examples/counters) - A parent rendering keyed child components that keep their own state.
- [Domains](https://github.com/Effect-TS/ui/tree/main/examples/domains) - Server rendering and hydration, with one `HttpApi` shared by client and server.
- [Interrupting commands](https://github.com/Effect-TS/ui/tree/main/examples/interrupting-commands) - Cancel concurrent uploads one at a time or all at once.
- [Native](https://github.com/Effect-TS/ui/tree/main/examples/native) - Expo app with native routing, deep links, and list animations.
- [Routing](https://github.com/Effect-TS/ui/tree/main/examples/routing) - Typed routes with Schema params, a lazy page, and a query.
- [Snake TUI](https://github.com/Effect-TS/ui/tree/main/examples/snake-tui) - Terminal port of the web game that reuses its domain logic.
- [Virtual list](https://github.com/Effect-TS/ui/tree/main/examples/virtual-list) - Virtualized chat, table, and grid demos.
- [Web components](https://github.com/Effect-TS/ui/tree/main/examples/web-components) - Shoelace and other custom elements with Schema-typed properties and events.

### Community

- [effect-ui-crossfilter](https://github.com/willium/effect-ui-crossfilter) - Crossfilters a million flights with DuckDB-WASM, cancelling superseded queries.
- [effect-ui-playground](https://github.com/aldotestino/effect-ui-playground) - One component's logic shared by web, terminal, and native views.
- [effect-ui-ssr-lazy-routes](https://github.com/patroza/effect-ui-ssr-lazy-routes) - SSR with per-route chunks, per-page RPC clients, and bundle checks.
- [Folio Kanban](https://github.com/igouss/folio-kanban-tea) - One Kanban app on DOM, Zed's GPUI, and Android Fabric hosts.
- [Optio](https://github.com/mariusom/optio) - App migrated from Foldkit and LiveStore, with the full [migration PR](https://github.com/mariusom/optio/pull/38).
- [Reelshelf Discord Activity](https://github.com/PlusCosmic/reelshelf/tree/main/frontend/src/components/Activity) - Effect UI slice of a live React app, built on Discord's Embedded App SDK.
- [repo-dive](https://github.com/kachkaev/repo-dive/tree/main/dashboard-effect-ui) - React dashboard port, with a checklist for carrying React changes over.
- [Streamsy issue tracker](https://github.com/gingerhendrix/streamsy/tree/main/examples/issue-tracker-demo-effect-ui) - Sync engine wrapped as queries and commands, with optimistic writes.
- [web-framework-comparison](https://github.com/rhino-labs/web-framework-comparison) - One site in seven frameworks, Effect UI included, measured for JS weight and LCP.

## Apps

- [blank](https://github.com/acoyfellow/blank) - Task board for parallel coding agents on a Cloudflare Durable Object.
- [Cheffect](https://github.com/tim-smart/cheffect-eui) - Local-first recipe and meal planner with encrypted sync.
- [Claptraps](https://github.com/eersnington/rivet-claptrap) - Client that streams and steers background AI agents.
- [Effective Analytics Workbench](https://github.com/dsiem/effective-analytics-workbench) - Databricks analytics starter with Genie chat and maps, plus Foldkit migration notes.
- [elianiva.com](https://github.com/elianiva/elianiva.com) - Personal site whose islands hydrate when visible or idle.
- [Hazel Chat](https://github.com/MapleTechLabs/hazel/tree/main/apps/web) - Real-time chat client whose screens are shared with an iOS app.
- [invoice](https://github.com/Vicentesan/invoice) - Billing editor with a live PDF preview, sharing its domain with a CLI.
- [Lasso](https://github.com/execution-associates/lasso) - Self-hosted cockpit for coding-agent terminals, with xterm.js inside Effect UI.
- [MCP Gateway](https://github.com/zaherg/mcp-gateway) - macOS menu-bar app for sharing MCP servers, ported from React on Electrobun.
- [Munch Manor](https://github.com/Tanner-Scadden/munch-manor) - Co-op pixel-art zombie shooter with seeded replays.
- [Quorum](https://github.com/elianiva/quorum) - Systems design game with a WebGL board inside components.
- [rat-stack](https://github.com/joelhooks/rat-stack/tree/main/apps/web) - Site migrating from Foldkit page by page, with both running side by side.
- [Stream Switcher](https://github.com/devinjameson/stream-switcher) - macOS OBS scene switcher in a Swift web view, tested against a fake OBS server.
- [Tango Video Search](https://github.com/rtzll/tango-video-search) - Faceted search, server-rendered on Cloudflare Workers and hydrated.

## Libraries

### Rendering hosts

- [Effect SwiftUI](https://github.com/tanvesh01/effect-swiftui) - Renders components as native SwiftUI views on macOS and iOS, with no web view.
- [effect-ui-emacs](https://github.com/joshkoshbgosh/effect-ui-emacs) - Renders components into Emacs buffers, mode lines, and frames.
- [effect-ui-three](https://github.com/filipfalcon/effect-ui-three) - Renders components as a Three.js scene graph.
- [NativeScript Effect UI](https://github.com/nstudio/ns-effect-ui) - Runs Effect UI views and kit components on native iOS, Android, and desktop.
- [Silk UI](https://github.com/silk-lang/SilkUI/tree/main/modules/js/examples/effect-ui-showcase) - GPU-rendered native runtime that runs the browser host unchanged.

### Components

- [Effect UI SDK bindings](https://github.com/boozedog/effect-ui-sdk) - Typed bindings for Vercel UI SDK's web components.
- [effect-ui-dnd](https://github.com/Butch78/effect-ui-dnd) - Headless drag and drop with keyboard and screen reader support.
- [effectcn](https://www.effectcn.com/) - Copy-in Tailwind components built on `@effect/ui-kit`.
- [Fridgedoor Carousel](https://github.com/jer-k/fridgedoor/tree/main/packages/carousel) - Headless swipeable pager, carousel, and lightbox.
- [shadcn-effect](https://github.com/rayli09/shadcn-effect) - Port of shadcn/ui, installable through the shadcn CLI.
- [ui-sdk-effect-ui](https://github.com/corpooo/ui-sdk-effect-ui) - Headless components on Vercel UI SDK's core primitives.
- [UiContext](https://github.com/checkfu/uicontext) - UI kit built on Effect UI and StyleX.
- [Weft](https://github.com/kndwin/weft) - Themeable copy-in components for web, terminal, and native.

### Other

- [Animus](https://github.com/codecaaron/animus/tree/main/packages/effect-ui) - Typed style builder that extracts static CSS at build time.
- [Effect UI Route Tree](https://github.com/cill-i-am/effect-ui-route-tree) - Nested routes with scoped guards, shared loaders, and cleanup.
- [effect-ui-agent](https://github.com/MaxFabian25/effect-ui-agent) - Lets AI agents read state and run allow-listed, Schema-validated actions.

## Tools

- [Alchemy](https://github.com/alchemy-run/alchemy/blob/main/website/src/content/docs/cloudflare/frontend/effect-ui.mdx) - Deploy browser-only, prerendered, or SSR apps to Cloudflare, AWS, and more.
- [Astro Effect UI](https://github.com/opsydyn/fold-kit-experiments/tree/main/packages/astro-effect-ui) - Astro renderer for server-rendered components and hydrated islands.
- [NativeScript compiler](https://github.com/nstudio/nativescript-compiler/tree/main/packages/effect-ui) - Compiles NativeScript Effect UI apps to Swift and Kotlin, with no JavaScript runtime.
- [OpenComponents template](https://github.com/opencomponents/vite-templates/tree/main/packages/create-oc/templates/esm.effect) - `create-oc` template for server-rendered micro frontends.
- [Plover](https://github.com/masseater/masseater.dev/tree/main/libs/plover) - Cloudflare Workers framework with server-only modules called over Effect RPC.
- [purescript-effect](https://github.com/fahmiirsyadk/purescript-effect) - PureScript bindings for Effect, including Effect UI.
- [thecasebook](https://github.com/ryanlanciaux/thecasebook) - Component gallery with prop controls, replay, and screenshot diffs.
- [VibeLang](https://github.com/smithersai/vibelang/tree/main/templates/effect-ui) - Language that compiles to Effect, with an Effect UI starter template.

## Background

- [Commands and Subscriptions](https://github.com/evancz/guide.elm-lang.org/blob/master/book/effects/README.md) - Elm's side effects as values, the model for Effect UI's.
- [Effect Office Hours 56](https://www.youtube.com/watch?v=EbrjgWnOfX4) - Devin Jameson walks through Effect UI's design the day before launch.
- [Foldkit](https://github.com/foldkit/foldkit) - Whole-app Elm Architecture for Effect, which Effect UI succeeds. See the [announcement](https://foldkit.dev/blog/foldkit-joins-effect).
- [Making Impossible States Impossible](https://www.youtube.com/watch?v=IcgmSRJHu_8) - Richard Feldman on modeling state so invalid states can't exist.
- [Original proposal](https://github.com/Effect-TS/effect/pull/10483) - Tim Smart's first `effect/ui` pull request.
- [Structure](https://github.com/evancz/guide.elm-lang.org/blob/master/book/webapps/structure.md) - Elm's case against components, the trade-off Effect UI makes the other way.
- [The Elm Architecture](https://github.com/evancz/guide.elm-lang.org/blob/master/book/architecture/README.md) - Model, view, and update, from the Elm guide.

## Contributing

See the [contribution guidelines](CONTRIBUTING.md).
