# Demo script: one token, every platform (about 10 minutes)

**The point:** a designer changes one value in Tokens Studio, and the Flutter app and the web app both update, in light and dark, with no hand-edited Dart or CSS.

## Before the meeting

```bash
git clone https://github.com/sagnik-neosapien/token-studio-demo.git && cd token-studio-demo
npm ci                      # Style Dictionary + sd-transforms
(cd web && npm ci)          # React web app
(cd app && flutter pub get) # Flutter app
git checkout -b demo/brand-change
```

Open four things side by side:

1. The **Neo Tokens Demo** Figma file (Screens page).
2. A terminal at the repo root.
3. The Flutter app: `cd app && flutter run -d chrome` (or a simulator: `flutter run -d ios` / `-d android`).
4. The web app: `cd web && npm run dev`, then open the printed URL.

If you can't run locally, the hosted page (link in the README) shows both apps side by side; the change itself then comes from the before and after screenshots in `docs/screens/`.

## 1. Figma, light and dark (30 s)

Show the Screens page: top row light, bottom row dark. Click a card: its fill is `card/bg`, its radius `card/radius`. Open **Local variables**: `Primitives`, `Theme · Light`, `Theme · Dark`. Nothing on the canvas is a raw hex value.

> On our Figma Starter plan a collection can have one mode, so light and dark are two collections. On a paid plan they are one collection with two modes.

## 2. The tokens in Git (1 min)

```bash
ls tokens tokens/semantic
cat 'tokens/$themes.json'
```

- `primitives.json`: palette and scales. Point at `space.4 = {space.base} * 4` (Tokens Studio maths).
- `semantic/light.json` vs `semantic/dark.json`: same names, different references.
- `component.json`: `card.radius = {radius.3}`, `button.primary.bg = {brand.primary}`.
- `$themes.json`: theme group `mode` with `light` and `dark`.

## 3. Build (1 min)

```bash
npm run tokens
```

Open `app/lib/theme/tokens.g.dart` (the `NeoTokens` ThemeExtension with `static const light` and `dark`) and `web/src/tokens.css` (`:root` and `[data-theme="dark"]`). Both say "GENERATED FILE. Do not edit."

## 4. The two apps (1 min)

Flutter and web side by side. Toggle dark mode on Settings in each. Turn on **Tokens** (top right) and long-press a memory card: it lists `card.bg`, `card.radius → {radius.3}`, and the value each one has right now. The web app shows the same names plus the CSS variable.

## 5. The change (2 min)

Edit two lines, as a designer would in Tokens Studio:

```bash
# brand.primary: {color.green.500} -> {color.green.600}  (light and dark)
sed -i '' 's/"primary": { "$value": "{color.green.500}"/"primary": { "$value": "{color.green.600}"/' tokens/semantic/light.json tokens/semantic/dark.json
# card.radius: {radius.3} -> {radius.4}
sed -i '' 's/"radius":  { "$value": "{radius.3}"/"radius":  { "$value": "{radius.4}"/' tokens/component.json
npm run tokens
```

(On Linux drop the `''` after `-i`.)

- Flutter: press `r` in the `flutter run` terminal (hot reload). Buttons go darker green, cards get rounder.
- Web: Vite updates the page by itself.
- Toggle dark mode in both: the change is there too.

## 6. The pull request (1 min)

```bash
git add -A && git commit -m "Brand primary to green 600, rounder cards"
git diff main --stat
```

The diff is two token lines plus the generated Dart and CSS. CI (`.github/workflows/tokens.yml`) fails a PR whose generated files don't match the tokens, and rebuilds the Flutter goldens, so reviewers see the visual change.

## 7. The guardrail (1 min)

Hard-code a colour in widget code:

```bash
cd app
sed -i '' 's/color: t.cardBg,/color: const Color(0xFFFF0000),/' lib/widgets/components.dart
flutter test test/no_raw_values_test.dart   # fails and names the line
git checkout lib/widgets/components.dart
cd ../web && npm run check:raw               # same rule for the web app
```

## 8. Who did what (1 min)

| Designer | Developer |
|---|---|
| Changed `brand.primary` and `card.radius` in Tokens Studio | Ran `npm run tokens` (CI checks it) |
| Pushed a branch from the plugin | Reviewed one PR with the token diff and golden diff |
| Never touched Dart or CSS | Never copied a hex value from Figma |

## Fallback

If the live build fails, use the screenshots in `docs/screens/`:

| | Before | After |
|---|---|---|
| Home, light | `before-home_light.png` | `after-home_light.png` |
| Home, dark | `before-home_dark.png` | `after-home_dark.png` |
| Ask Neo, light | `before-ask_neo_light.png` | `after-ask_neo_light.png` |
| Settings, dark | `before-settings_dark.png` | `after-settings_dark.png` |
| Desktop width | `before-home_desktop_light.png` | `after-home_desktop_light.png` |
| Token inspector | `before-inspector_light.png` | |

## Running on a phone or simulator later

From the `app/` folder on your laptop:

```bash
flutter devices                 # lists simulators and connected phones
flutter run -d <device-id>      # iOS simulator, Android emulator or a USB phone
```

iOS needs Xcode and a signing team set in `app/ios/Runner.xcworkspace` for a real device; the simulator needs nothing extra. Android needs Android Studio's SDK and USB debugging on the phone.
