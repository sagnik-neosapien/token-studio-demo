# token-studio-demo

One design token travels from Figma to every platform: Tokens Studio writes JSON to Git, Style Dictionary turns it into Dart and CSS, and the Flutter app and the web app both read the generated files. Change a token, run one command, and both apps update in light and dark.

```mermaid
flowchart LR
  F["Figma variables<br/>Neo Tokens Demo file"] <-->|Tokens Studio<br/>GitHub sync| T["tokens/*.json<br/>primitives · semantic · component<br/>$themes.json"]
  T -->|npm run tokens<br/>Style Dictionary + sd-transforms| D["app/lib/theme/tokens.g.dart<br/>NeoTokens ThemeExtension"]
  T --> C["web/src/tokens.css<br/>CSS custom properties"]
  D --> A["Flutter app<br/>iOS · Android · web"]
  C --> W["Web app (React)<br/>stands in for Electron and Astro"]
  T -.->|PR touches tokens/| CI["CI: tokens:check<br/>flutter test + goldens · web build"]
```

## What's here

| Path | What it is |
|---|---|
| `tokens/` | Token JSON in Tokens Studio multi-file format. Naming rules in [`tokens/README.md`](tokens/README.md). |
| `build/build.mjs` | Style Dictionary v5 build with `@tokens-studio/sd-transforms`, one run per theme from `$themes.json`. |
| `build/formats/flutter-theme-extension.mjs` | Our own Style Dictionary format that writes the `NeoTokens` `ThemeExtension` (no third-party generator). |
| `app/` | Flutter app: Home, Ask Neo, Settings, dark mode, token inspector, raw-value test, goldens. |
| `web/` | React + Vite web app with the same screens, styled only with the generated CSS variables. |
| `docs/demo-script.md` | The 10-minute walkthrough with exact commands. |
| `docs/designer-setup.md` | Connecting Tokens Studio's GitHub sync to `tokens/` (manual, in Figma). |
| `docs/screens/` | Before and after screenshots of the token change, for the fallback. |

## Commands

```bash
npm ci && npm run tokens          # regenerate Dart and CSS from tokens/
npm run tokens:check              # fail if generated files are out of date (CI runs this)

cd app && flutter pub get
flutter run -d chrome             # or a simulator or phone: flutter devices, then flutter run -d <id>
flutter analyze && flutter test   # includes goldens and test/no_raw_values_test.dart

cd web && npm ci
npm run dev                       # Vite dev server, updates live when tokens.css changes
npm run build                     # runs check:raw (no raw colours) and a type check first
```

## Notes

- Style Dictionary is on v5 because the current `@tokens-studio/sd-transforms` (v2) requires it. The config API is the same as v4.
- Flutter 3.47+ ships Material as `package:material_ui`; the generated Dart imports that. The format takes a `materialImport` option if the main app still uses `package:flutter/material.dart`.
- Goldens are rendered on Linux (CI and the container this was built in). On a Mac they can differ by a few pixels; regenerate with `flutter test --update-goldens` if you want local goldens.
- Fonts: Work Sans (SIL Open Font License) is bundled in `app/assets/fonts` and loaded from `@fontsource/work-sans` on the web.
- All sample content is invented.
