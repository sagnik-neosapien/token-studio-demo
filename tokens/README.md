# Token taxonomy

Tokens Studio reads and writes these files through its GitHub sync (folder mode, path `tokens/`).
One file per token set. `$themes.json` says which sets make up each theme, `$metadata.json` keeps the set order.

## Three tiers

| Tier | File | What it holds | May reference |
|---|---|---|---|
| Primitives | `primitives.json` | Raw palette and scales: `color.green.500`, `space.4`, `radius.3`, `font.size.md`, `typography.title`, `shadow.raised` | Other primitives only (for maths and composites) |
| Semantic | `semantic/light.json`, `semantic/dark.json` | What a value is for: `text.primary`, `surface.raised`, `brand.primary`, `state.agent.working` | Primitives only. Never a raw value. |
| Component | `component.json` | One component's decisions: `button.primary.bg`, `card.radius`, `chip.bg`, `nav.width` | Semantic tokens, or primitive scales for sizes |

Light and dark have the same semantic token names with different references. Components never know about modes.

## Naming rules

- Lower-case, dot-separated paths: `state.agent.working`, not `stateAgentWorking` or `State/Agent`.
  (Figma shows the same path with `/`: `state/agent/working`.)
- Order is tier, then category, then role, then variant: `button.primary.bg`.
- Name by purpose, not by value: `brand.primary`, never `green` or `mint` in a semantic name.
- Scales are numbered by step, not pixels: `space.4` is 16px because the base is 4.
- Use maths in Tokens Studio for scales: `space.4 = {space.base} * 4`. Change `space.base` and every step follows.
- Add a `$description` when the purpose isn't obvious from the name.

## How a name shows up in code

| Token | CSS | Dart |
|---|---|---|
| `text.primary` | `var(--text-primary)` | `context.tokens.textPrimary` |
| `card.radius` | `var(--card-radius)` | `context.tokens.cardRadius` |
| `typography.title` | `font: var(--typography-title)` | `context.tokens.typographyTitle` |
