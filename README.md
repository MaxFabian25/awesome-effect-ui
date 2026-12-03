# Awesome Effect UI [![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

A curated list of resources for Effect UI, the [Effect](https://effect.website/) frontend library. Each component is its own Elm Architecture program, and one core renders to the DOM, server, terminal, and native.

Effect UI ships in `effect` 4.2. [Effect-TS/ui](https://github.com/Effect-TS/ui), its preview repo, is archived.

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

- [Introducing Effect UI](https://effect.website/blog/effect-ui) - The official announcement: why it exists and what a component looks like.
- [Live demos](https://ui.effect.website/) - The launch page, with interactive demos and the DevTools overlay.
- [Official guide](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/index.md) - Overview of `effect/ui` and a map of its topic guides.
- [Component Party](https://github.com/matschik/component-party.dev/tree/main/content) - Effect UI snippets side by side with React and other frameworks.
- [js-framework-benchmark results](https://github.com/Effect-TS/ui/blob/main/packages/ui/benchmark/js-framework-benchmark/README.md) - Effect UI against Foldkit, React, Vue, Svelte, and Solid, with methodology.
- [Effect Discord](https://discord.gg/effect-ts) - Effect's community chat, the place to ask questions.

## Official packages

- [`effect/ui`](https://github.com/Effect-TS/effect/tree/main/packages/effect/src/ui) - Core runtime with components, Commands, queries, routing, and test harnesses.
- [`effect/ui/html`](https://github.com/Effect-TS/effect/tree/main/packages/effect/src/ui/html) - Browser host, HTML elements, server rendering, and hydration.
- [`effect/ui/kit`](https://github.com/Effect-TS/effect/tree/main/packages/effect/src/ui/kit) - Unstyled components that handle behavior, focus, and ARIA.
- [`@effect/ui-devtools`](https://github.com/Effect-TS/effect/tree/main/packages/ui/devtools) - Message timeline, time travel, and an MCP server for coding agents.
- [`@effect/ui-native`](https://github.com/Effect-TS/effect/tree/main/packages/ui/native) - Native views through React Native's Fabric, without React.
- [`@effect/ui-opentui`](https://github.com/Effect-TS/effect/tree/main/packages/ui/opentui) - Terminal host and element vocabulary for OpenTUI.

## Guides

- [Basics](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/01_basics/LLMS.md) - Imports and setup, component shape, naming, Model updates, and Commands.
- [Composition](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/02_composition/LLMS.md) - Children and their events, Layers, slots, code splitting, and project structure.
- [Headless components](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/03_headless/LLMS.md) - Components that own behavior and ARIA but no markup, and how to draw them.
- [Data](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/04_data/LLMS.md) - Queries, stream queries, list-to-detail previews, and optimistic writes.
- [State](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/05_state/LLMS.md) - Props or the Model, shared state, Atoms, and what Back and forward restore.
- [Forms and files](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/06_forms/LLMS.md) - Validation, server checks, secret fields, and reading and downloading files.
- [Browser APIs](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/07_browser/LLMS.md) - Mounts for third-party widgets, page-wide keys, canvas, SVG, and web components.
- [Routing](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/08_routing/LLMS.md) - Typed routes, the document head, URL search state, and view transitions.
- [Server rendering](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/09_server/LLMS.md) - Hydration, and Markdown pages with component islands.
- [Testing](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/10_testing/LLMS.md) - Stories for `update`, Scenes for the view, Plays for the mounted tree, and whole-app tests.
- [Kit](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/11_kit/LLMS.md) - Dialogs, selects, fields, and toasts from the unstyled kit, and how to style them.
- [Other hosts](https://github.com/Effect-TS/effect/blob/main/ai-docs/src/90_ui/12_hosts/LLMS.md) - Terminal, native, and devtools, plus sharing one component's logic across hosts.

## Examples

### Official

- [Auth](https://github.com/Effect-TS/ui/tree/main/examples/auth) - Logged-in and logged-out routes with a session service.
- [Canvas art](https://github.com/Effect-TS/ui/tree/main/examples/canvas-art) - Canvas shapes derived from the model, animated by a frame subscription.
- [Counter](https://github.com/Effect-TS/ui/tree/main/examples/counter) - The quick start with kit buttons, a Story test, and DevTools cases.
- [Counters](https://github.com/Effect-TS/ui/tree/main/examples/counters) - A parent rendering keyed child components that keep their own state.
- [Domains](https://github.com/Effect-TS/ui/tree/main/examples/domains) - Server rendering and hydration, with one `HttpApi` shared by client and server.
- [File preview](https://github.com/Effect-TS/ui/tree/main/examples/file-preview) - Read a chosen file in a cancellable command, covered by a Play test.
- [Interrupting commands](https://github.com/Effect-TS/ui/tree/main/examples/interrupting-commands) - Cancel concurrent uploads one at a time or all at once.
- [Launch page](https://github.com/Effect-TS/ui/tree/main/examples/launch) - Source of ui.effect.website, with live demos and the DevTools overlay.
- [Native](https://github.com/Effect-TS/effect/tree/main/examples/ui/native) - Expo app with native routing, deep links, and list animations.
- [Native macOS](https://github.com/Effect-TS/effect/tree/main/examples/ui/native-macos) - The native screens as a macOS app on react-native-macos.
- [Routing](https://github.com/Effect-TS/ui/tree/main/examples/routing) - Typed routes with Schema params, a lazy page, and a query.
- [Routing TUI](https://github.com/Effect-TS/ui/tree/main/examples/routing-tui) - Terminal issue tracker navigating with the router's screen stack.
- [Snake](https://github.com/Effect-TS/ui/tree/main/examples/snake) - Browser game with Story, Scene, and Play tests.
- [Snake TUI](https://github.com/Effect-TS/ui/tree/main/examples/snake-tui) - Terminal port of the web game that reuses its domain logic.
- [Virtual list](https://github.com/Effect-TS/ui/tree/main/examples/virtual-list) - Virtualized chat, table, and grid demos.
- [Web components](https://github.com/Effect-TS/ui/tree/main/examples/web-components) - Shoelace and other custom elements with Schema-typed properties and events.

### Community

- [effect-ui-crossfilter](https://github.com/willium/effect-ui-crossfilter) - Crossfilters a million flights with DuckDB-WASM, cancelling superseded queries.
- [effect-ui-playground](https://github.com/aldotestino/effect-ui-playground) - One component's logic shared by web, terminal, and native views.
- [effect-ui-ssr-lazy-routes](https://github.com/patroza/effect-ui-ssr-lazy-routes) - SSR with per-route chunks, per-page RPC clients, and bundle checks.
- [Folio Kanban](https://github.com/igouss/folio-kanban-tea) - One Kanban app on DOM, Zed's GPUI, and Android Fabric hosts.
- [Reelshelf Discord Activity](https://github.com/PlusCosmic/reelshelf/tree/main/frontend/src/components/Activity) - Effect UI slice of a live React app, built on Discord's Embedded App SDK.
- [repo-dive](https://github.com/kachkaev/repo-dive/tree/main/dashboard-effect-ui) - React dashboard port, with a checklist for carrying React changes over.
- [Streamsy issue tracker](https://github.com/gingerhendrix/streamsy/tree/main/examples/issue-tracker-demo-effect-ui) - Sync engine wrapped as queries and commands, with optimistic writes.
- [web-framework-comparison](https://github.com/rhino-labs/web-framework-comparison) - One site in seven frameworks, Effect UI included, measured for JS weight and LCP.

## Apps

- [attn](https://github.com/SolenesInc/attn/tree/main/mobile/app) - Phone app for an agent-session hub, on native Effect UI with encrypted push.
- [Bafle](https://github.com/5h1rU/bafle/tree/main/packages/web) - Audius music player whose pages swap only once data and art are ready.
- [blank](https://github.com/acoyfellow/blank) - Task board for parallel coding agents on a Cloudflare Durable Object.
- [Cheffect](https://github.com/tim-smart/cheffect-eui) - Local-first recipe and meal planner with encrypted sync.
- [Claptraps](https://github.com/eersnington/rivet-claptrap) - Client that streams and steers background AI agents.
- [Effective Analytics Workbench](https://github.com/dsiem/effective-analytics-workbench) - Databricks analytics starter with Genie chat and maps.
- [elianiva.com](https://github.com/elianiva/elianiva.com) - Personal site whose islands hydrate when visible or idle.
- [Hazel Chat](https://github.com/MapleTechLabs/hazel/tree/main/apps/web) - Real-time chat client whose screens are shared with an iOS app.
- [invoice](https://github.com/Vicentesan/invoice) - Billing editor with a live PDF preview, sharing its domain with a CLI.
- [Lasso](https://github.com/execution-associates/lasso) - Self-hosted cockpit for coding-agent terminals, with xterm.js inside Effect UI.
- [LiSCA](https://github.com/keejkrej/lisca) - Microscopy analysis desktop apps for live-cell imaging.
- [MCP Gateway](https://github.com/zaherg/mcp-gateway) - macOS menu-bar app for sharing MCP servers, built on Electrobun.
- [Munch Manor](https://github.com/Tanner-Scadden/munch-manor) - Co-op pixel-art zombie shooter with seeded replays.
- [Optio](https://github.com/mariusom/optio) - Time and motion study app for phones on the shop floor.
- [Quorum](https://github.com/elianiva/quorum) - Systems design game with a WebGL board inside components.
- [rat-stack](https://github.com/joelhooks/rat-stack/tree/main/apps/web) - Site migrating from Foldkit page by page, with both running side by side.
- [Store](https://github.com/zohaibakber/store/tree/main/apps/desktop) - Offline-first Electron inventory app with a SQLite replica synced through Durable Objects.
- [Samebase](https://github.com/samebase/samebase/tree/main/packages/alchemy-dashboard) - Dashboard of Alchemy deployments, with commits, checks, and pull request previews.
- [Stream Switcher](https://github.com/devinjameson/stream-switcher) - macOS OBS scene switcher in a Swift web view, tested against a fake OBS server.
- [Tango Video Search](https://github.com/rtzll/tango-video-search) - Faceted search, server-rendered on Cloudflare Workers and hydrated.

## Libraries

### Rendering hosts

- [Effect SwiftUI](https://github.com/tanvesh01/effect-swiftui) - Renders components as native SwiftUI views on macOS and iOS, with no web view.
- [Effect UI on Nitro UI](https://github.com/goetzrobin/effect-ui-on-nitro-ui) - Draws real UIKit views from the main thread, with each trade-off demoed on screen.
- [effect-ui-emacs](https://github.com/joshkoshbgosh/effect-ui-emacs) - Renders components into Emacs buffers, mode lines, and frames.
- [effect-ui-three](https://github.com/filipfalcon/effect-ui-three) - Three.js scenes as Effect UI components, like React Three Fiber for React.
- [NativeScript Effect UI](https://github.com/nstudio/ns-effect-ui) - Runs Effect UI views and kit components on native iOS, Android, and desktop.
- [PocketJS host](https://github.com/pocket-nexus/ax333/tree/main/adapters/effect-ui) - Draws components as native pixels through PocketJS, tested on a real Sony PSP.
- [Silk UI](https://github.com/silk-lang/SilkUI/tree/main/modules/js/examples/effect-ui-showcase) - GPU-rendered native runtime that runs the browser host unchanged.

### Components

- [Effect UI SDK bindings](https://github.com/boozedog/effect-ui-sdk) - Typed bindings for Vercel UI SDK's web components.
- [effect-ui-dnd](https://github.com/Butch78/effect-ui-dnd) - Headless drag and drop with keyboard and screen reader support.
- [effectcn](https://github.com/MadsNyl/effectcn) - Copy-in Tailwind components built on the Effect UI kit.
- [Fridgedoor Carousel](https://github.com/jer-k/fridgedoor/tree/main/packages/carousel) - Headless swipeable pager, carousel, and lightbox.
- [shadcn-effect](https://github.com/shadcn-labs/shadcn-effect) - Port of shadcn/ui on the Effect UI kit, installable through the shadcn CLI.
- [UiContext](https://github.com/checkfu/uicontext) - UI kit built on Effect UI and StyleX.
- [Weft](https://github.com/kndwin/weft) - Themeable copy-in components for web, terminal, and native.

### Other

- [Animus](https://github.com/codecaaron/animus/tree/main/packages/effect-ui) - Typed style builder that extracts static CSS at build time.
- [arcadekit Effect UI](https://github.com/lucasthevenet/arcadekit/tree/main/packages/effect-ui) - Plays arcadekit browser games on a canvas, wired in as Subscriptions and Commands.
- [foldkit-viz](https://github.com/opsydyn/fold-kit-experiments/tree/main/packages/foldkit-viz) - Charting primitives with Effect UI renderers, no D3 required.
- [Effect UI Route Tree](https://github.com/cill-i-am/effect-ui-route-tree) - Nested routes with scoped guards, shared loaders, and cleanup.
- [effect-ui-agent](https://github.com/MaxFabian25/effect-ui-agent) - Lets AI agents read state and run allow-listed, Schema-validated actions.
- [effect-ui-extra](https://github.com/MaxFabian25/effect-ui-extra) - WAI-ARIA pattern and RTL checks, an OKLCH theme and contrast engine, and widgets for the Effect UI kit.
- [effect-ui-openui](https://github.com/knownasilya/effect-ui-openui) - OpenUI Lang bindings that render streamed, model-generated UI.
- [effect-ui-tsx](https://github.com/priemskiyyy/effect-ui-tsx) - Write components as a model, a controller, and a plain TSX view.
- [Pleat](https://github.com/Manzanita-Research/pleat) - Algebraic typed styles compiled to atomic CSS, piped onto `Html` builders.

## Tools

- [Alchemy](https://github.com/alchemy-run/alchemy/blob/main/website/src/content/docs/cloudflare/frontend/effect-ui.mdx) - Deploy browser-only, prerendered, or SSR apps to Cloudflare, AWS, and more.
- [Astro Effect UI](https://github.com/opsydyn/fold-kit-experiments/tree/main/packages/astro-effect-ui) - Astro renderer for server-rendered components and hydrated islands.
- [effect-ui-vite](https://github.com/ronanyeah/effect-ui-vite) - Vite starter with strictest TypeScript and lint bans on type escape hatches.
- [NativeScript compiler](https://github.com/nstudio/nativescript-compiler/tree/main/packages/effect-ui) - Compiles NativeScript Effect UI apps to Swift and Kotlin, with no JavaScript runtime.
- [OpenComponents template](https://github.com/opencomponents/vite-templates/tree/main/packages/create-oc/templates/esm.effect) - `create-oc` template for server-rendered micro frontends.
- [oxlint-effect](https://github.com/opsydyn/oxlint-effect) - Oxlint rules that keep I/O and runtime escapes out of update and view code.
- [Plover](https://github.com/masseater/masseater.dev/tree/main/libs/plover) - Cloudflare Workers framework with server-only modules called over Effect RPC.
- [purescript-effect](https://github.com/fahmiirsyadk/purescript-effect) - PureScript bindings for Effect, including Effect UI.
- [thecasebook](https://github.com/ryanlanciaux/thecasebook) - Component gallery with prop controls, replay, and screenshot diffs.
- [VibeLang](https://github.com/smithersai/vibelang/tree/main/templates/effect-ui) - Language that compiles to Effect, with an Effect UI starter template.

## Background

### Elm

- [Commands and Subscriptions](https://github.com/evancz/guide.elm-lang.org/blob/master/book/effects/README.md) - Elm's side effects as values, the model for Effect UI's.
- [Elm Architecture Tutorial (2016)](https://github.com/evancz/elm-architecture-tutorial/tree/dc1f52b156) - Elm's original nested components, the approach Effect UI revives.
- [Making Impossible States Impossible](https://www.youtube.com/watch?v=IcgmSRJHu_8) - Richard Feldman on modeling state so invalid states can't exist.
- [Structure](https://github.com/evancz/guide.elm-lang.org/blob/master/book/webapps/structure.md) - Elm's case against components, the trade-off Effect UI makes the other way.
- [The Elm Architecture](https://github.com/evancz/guide.elm-lang.org/blob/master/book/architecture/README.md) - Model, view, and update, from the Elm guide.

### History

- [Foldkit](https://github.com/foldkit/foldkit) - Effect UI's whole-app predecessor. See the [announcement](https://foldkit.dev/blog/foldkit-joins-effect).
- [Effect Office Hours 29 (May 2026)](https://www.youtube.com/watch?v=-RmRdE3gID0) - Devin Jameson unveils Foldkit, with SSR, Scene tests, and the DevTools MCP.
- [Cause & Effect 9 (July 2026)](https://www.youtube.com/watch?v=MyKLh5CMpeY) - Foldkit versus React, schema-first state, and a live pixel-art build.
- [Original proposal (November 2026)](https://github.com/Effect-TS/effect/pull/10483) - Tim Smart's first `effect/ui` pull request.
- [Big Plans (November 2026)](https://www.youtube.com/watch?v=9E4M8I-4yHs) - Foldkit joins Effect, and Effect UI emerges from it.
- [Effect Miami #3 (November 2026)](https://www.youtube.com/watch?v=BA1lV8JgUqM) - Devin Jameson on one Effect approach to frontend, for agents and humans.
- [Effect Office Hours 56 (November 2026)](https://www.youtube.com/watch?v=EbrjgWnOfX4) - Devin Jameson walks through Effect UI's design the day before launch.

## Contributing

See the [contribution guidelines](CONTRIBUTING.md).
