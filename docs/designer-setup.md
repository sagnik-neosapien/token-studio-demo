# Designer setup: connect Tokens Studio to this repo

These steps are done once, by hand, in Figma. Claude cannot run the Tokens Studio plugin.

## 1. Open the file and the plugin

1. Open the **Neo Tokens Demo** Figma file.
2. Run **Plugins → Tokens Studio for Figma**.

## 2. Add the GitHub sync provider

1. In Tokens Studio, go to **Settings → Sync providers → Add new → GitHub**.
2. Fill in:
   - **Name**: `neo-tokens-demo`
   - **Personal access token**: a fine-grained GitHub token with *Contents: read and write* on this repo only. Each designer uses their own token; it is stored in their Figma client, not in the file.
   - **Repository**: `sagnik-neosapien/neo-tokens-demo` (or wherever the repo lives)
   - **Branch**: `main`
   - **File path**: `tokens` (a folder, not a file, so Tokens Studio uses multi-file sync, which needs a Tokens Studio Pro licence)
   - **Base URL**: leave empty for github.com
3. Save. Tokens Studio pulls `primitives`, `semantic/light`, `semantic/dark` and `component`, plus the `mode` theme group with `light` and `dark`.

## 3. Turn tokens into Figma variables

1. Open **Themes**, check that `mode → light` and `mode → dark` are there (themes are a Pro feature).
2. Use **Styles & Variables** to export the themes to Figma variables.
3. On a paid Figma plan the two themes become one collection with Light and Dark modes. This demo file is on Figma Starter, which allows one mode per collection, so it has `Theme · Light` and `Theme · Dark` instead.

## 4. Make a change the way the team would

1. Create a branch in Tokens Studio (branch icon at the bottom, Pro), for example `design/brand-green-600`.
2. Edit `brand.primary` in `semantic/light` and `semantic/dark`: `{color.green.500}` → `{color.green.600}`.
3. **Push to GitHub** with a commit message. Open a pull request from that branch.
4. CI (`.github/workflows/tokens.yml`) rebuilds the Dart and CSS. A developer runs `npm run tokens`, commits the generated files to the same branch, and the PR shows the token diff and the generated diff together.

## Notes

- Per Tokens Studio's docs, the free licence syncs to any Git provider as a **single file** only. Multi-file folder sync, themes, and creating or switching branches need **Tokens Studio Pro** (see the proposal deck for pricing). Designers without Pro see a multi-file repo as read-only.
- Light and Dark as modes of one collection need a **paid Figma plan**.
- Never edit `app/lib/theme/tokens.g.dart` or `web/src/tokens.css` by hand: CI fails on it.
