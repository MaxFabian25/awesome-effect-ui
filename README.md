# Awesome Effect UI [![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

A curated list of resources for [Effect UI](https://github.com/Effect-TS/ui), the [Effect](https://effect.website/) frontend library built on the Elm Architecture.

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

- [Introducing Effect UI](https://ui.effect.website/) - Launch page with live demos.
- [Quick start](https://github.com/Effect-TS/ui#quick-start) - First component and snapshot install.
- [Official guide](https://github.com/Effect-TS/ui/blob/main/LLMS.md) - Components, commands, queries, and shared state.
- [Component Party](https://github.com/matschik/component-party.dev/tree/main/content) - Effect UI side by side with other frameworks.

## Official packages

- [`@effect/ui`](https://github.com/Effect-TS/ui/tree/main/packages/ui) - Core, DOM, routing, SSR, hydration, and testing.
- [`@effect/ui-devtools`](https://github.com/Effect-TS/ui/tree/main/packages/ui-devtools) - Message inspector, time travel, and MCP server.
- [`@effect/ui-kit`](https://github.com/Effect-TS/ui/tree/main/packages/ui-kit) - Unstyled, accessible components.
- [`@effect/ui-native`](https://github.com/Effect-TS/ui/tree/main/packages/ui-native) - React Native host without React.
- [`@effect/ui-opentui`](https://github.com/Effect-TS/ui/tree/main/packages/ui-opentui) - Terminal host for OpenTUI.

## Guides

- [Custom elements](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/24_custom-elements.ts) - Use and publish web components.
- [Forms](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/26_forms.ts) - Validation with cross-field, async, and server errors.
- [Hydration](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/45_hydration.ts) - Reattach behavior to server-rendered markup.
- [Server rendering](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/40_server-rendering.ts) - Serve routed pages next to a JSON API.
- [State ownership](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/27_state-ownership.ts) - Props, model, events, or shared state.
- [Terminal apps](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/60_opentui.ts) - Build and test OpenTUI apps.
- [Testing](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/50_testing.ts) - Stories, Scenes, and Plays.
- [URL state](https://github.com/Effect-TS/ui/blob/main/ai-docs/src/10_ui/35_url-state.ts) - Search, filters, and pagination in the route.

## Examples

### Official

- [Auth](https://github.com/Effect-TS/ui/tree/main/examples/auth) - Guarded routes and a session service.
- [Canvas art](https://github.com/Effect-TS/ui/tree/main/examples/canvas-art) - Canvas drawing driven by animation frames.
- [Counter](https://github.com/Effect-TS/ui/tree/main/examples/counter) - The quick start with a Story test.
- [Counters](https://github.com/Effect-TS/ui/tree/main/examples/counters) - Keyed list of child components.
- [Domains](https://github.com/Effect-TS/ui/tree/main/examples/domains) - SSR and hydration with a shared `HttpApi`.
- [Interrupting commands](https://github.com/Effect-TS/ui/tree/main/examples/interrupting-commands) - Cancel concurrent work.
- [Native](https://github.com/Effect-TS/ui/tree/main/examples/native) - Expo app with native routing.
- [Routing](https://github.com/Effect-TS/ui/tree/main/examples/routing) - Typed routes, lazy pages, and queries.
- [Snake TUI](https://github.com/Effect-TS/ui/tree/main/examples/snake-tui) - Terminal game on OpenTUI.
- [Virtual list](https://github.com/Effect-TS/ui/tree/main/examples/virtual-list) - Chat, table, and grid virtualization.
- [Web components](https://github.com/Effect-TS/ui/tree/main/examples/web-components) - Typed third-party custom elements.

### Community

- [effect-ui-crossfilter](https://github.com/willium/effect-ui-crossfilter) - DuckDB-WASM crossfilter that cancels stale queries.
- [effect-ui-playground](https://github.com/aldotestino/effect-ui-playground) - One component on web, terminal, and native.
- [effect-ui-ssr-lazy-routes](https://github.com/patroza/effect-ui-ssr-lazy-routes) - SSR with per-route chunks and RPC clients.
- [Folio Kanban](https://github.com/igouss/folio-kanban-tea) - One app on DOM, GPUI, and Android hosts.
- [Optio](https://github.com/mariusom/optio) - [Migration](https://github.com/mariusom/optio/pull/38) from Foldkit and LiveStore.
- [repo-dive](https://github.com/kachkaev/repo-dive/tree/main/dashboard-effect-ui) - Port of a React dashboard.
- [Streamsy issue tracker](https://github.com/gingerhendrix/streamsy/tree/main/examples/issue-tracker-demo-effect-ui) - Sync engine with optimistic writes.

## Apps

- [blank](https://github.com/acoyfellow/blank) - Task board for parallel coding agents.
- [Cheffect](https://github.com/tim-smart/cheffect-eui) - Local-first recipe and meal planner.
- [Claptraps](https://github.com/eersnington/rivet-claptrap) - Streams and steers background AI agents.
- [elianiva.com](https://github.com/elianiva/elianiva.com) - Personal site with lazily hydrated islands.
- [Hazel Chat](https://github.com/MapleTechLabs/hazel/tree/main/apps/web-foldkit) - Real-time chat, with screens shared with iOS.
- [Munch Manor](https://github.com/Tanner-Scadden/munch-manor) - Co-op pixel-art zombie shooter.
- [Quorum](https://github.com/elianiva/quorum) - Systems design game with a WebGL board.
- [Stream Switcher](https://github.com/devinjameson/stream-switcher) - OBS scene switcher in a Swift web view.
- [Tango Video Search](https://github.com/rtzll/tango-video-search) - Faceted video search on Cloudflare Workers.

## Libraries

### Rendering hosts

- [Effect AppKit](https://github.com/tanvesh01/effect-appkit) - Native macOS AppKit controls.
- [effect-ui-emacs](https://github.com/joshkoshbgosh/effect-ui-emacs) - Emacs buffers and frames.
- [effect-ui-three](https://github.com/filipfalcon/effect-ui-three) - Three.js scene graphs.
- [NativeScript Effect UI](https://github.com/nstudio/ns-effect-ui) - Native iOS, Android, and desktop views.
- [Silk UI](https://github.com/silk-lang/SilkUI/tree/main/modules/js/examples/effect-ui-showcase) - GPU-rendered native runtime.

### Components

- [Effect UI SDK bindings](https://github.com/boozedog/effect-ui-sdk) - Bindings for Vercel UI SDK web components.
- [effect-ui-dnd](https://github.com/Butch78/effect-ui-dnd) - Accessible drag and drop.
- [effectcn](https://www.effectcn.com/) - Copy-in Tailwind components.
- [shadcn-effect](https://github.com/rayli09/shadcn-effect) - Port of shadcn/ui with a shadcn registry.
- [ui-sdk-effect-ui](https://github.com/corpooo/ui-sdk-effect-ui) - Components on Vercel UI SDK primitives.
- [Weft](https://github.com/kndwin/weft) - Themeable components for web, terminal, and native.

### Other

- [Animus](https://github.com/codecaaron/animus/tree/main/packages/effect-ui) - Typed styles extracted to static CSS.
- [Effect UI Route Tree](https://github.com/cill-i-am/effect-ui-route-tree) - Nested routes with scoped guards and loaders.
- [effect-ui-agent](https://github.com/MaxFabian25/effect-ui-agent) - Safe app actions for AI agents.

## Tools

- [Alchemy](https://github.com/alchemy-run/alchemy/blob/main/website/src/content/docs/cloudflare/frontend/effect-ui.mdx) - Deploy to Cloudflare, AWS, and more.
- [Astro Effect UI](https://github.com/opsydyn/fold-kit-experiments/tree/main/packages/astro-effect-ui) - Astro renderer with islands.
- [OpenComponents template](https://github.com/opencomponents/vite-templates/tree/main/packages/create-oc/templates/esm.effect) - Server-rendered micro frontends.
- [purescript-effect](https://github.com/fahmiirsyadk/purescript-effect) - PureScript bindings.
- [thecasebook](https://github.com/ryanlanciaux/thecasebook) - Component gallery and visual regression.
- [VibeLang](https://github.com/smithersai/vibelang/tree/main/templates/effect-ui) - Language that compiles to Effect, with an Effect UI template.

## Background

- [Commands and Subscriptions](https://github.com/evancz/guide.elm-lang.org/blob/master/book/effects/README.md) - Side effects as values, from the Elm guide.
- [Foldkit](https://github.com/foldkit/foldkit) - Effect UI's predecessor, with [upgrade plans](https://foldkit.dev/blog/foldkit-joins-effect).
- [Making Impossible States Impossible](https://www.youtube.com/watch?v=IcgmSRJHu_8) - Modeling state with types.
- [Original proposal](https://github.com/Effect-TS/effect/pull/10483) - Where Effect UI started.
- [Structure](https://github.com/evancz/guide.elm-lang.org/blob/master/book/webapps/structure.md) - Elm's case against components, which Effect UI embraces.
- [The Elm Architecture](https://github.com/evancz/guide.elm-lang.org/blob/master/book/architecture/README.md) - Model, view, and update.

## Contributing

See the [contribution guidelines](CONTRIBUTING.md).
