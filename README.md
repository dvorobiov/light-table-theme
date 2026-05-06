# light-table-theme

A port of the Light Table editor's "default" theme to modern developer tools, driven from a single canonical seed so the look stays coherent across the toolchain.

## What this is

[Light Table](https://github.com/LightTable/LightTable) was Chris Granger's ClojureScript editor (active 2012-2017). Its default theme - dark slate background, cool-toned pastel syntax tokens, bright pure-colour rainbow brackets - exists only as a CodeMirror CSS file. This repo adapts it to current tools whose theme schemas are different (Ghostty palette config, Zed JSON, Neovim Lua, etc.), with one canonical YAML seed at `seed/palette.yaml` driving every implementation.

## Implementations

| Tool | File | Install |
|---|---|---|
| **Ghostty** | [`implementations/ghostty/config`](implementations/ghostty/config) (all-in-one) or [`implementations/ghostty/themes/light-table`](implementations/ghostty/themes/light-table) (palette only) | All-in-one: `cp implementations/ghostty/config ~/.config/ghostty/config`. Palette only: `cp implementations/ghostty/themes/light-table ~/.config/ghostty/themes/`, then add `theme = light-table` to your main config |
| **Zed** | [`implementations/zed/light-table.json`](implementations/zed/light-table.json) | `mkdir -p ~/.config/zed/themes && cp implementations/zed/light-table.json ~/.config/zed/themes/`, then pick "Light Table Default" in Zed's theme selector |
| **Neovim** | [`implementations/nvim/colors/lighttable.lua`](implementations/nvim/colors/lighttable.lua) | `mkdir -p ~/.config/nvim/colors && cp implementations/nvim/colors/lighttable.lua ~/.config/nvim/colors/`, then `:colorscheme lighttable` |

## See it

Open [`examples/index.html`](examples/index.html) in a browser. Six languages (Python, bash, SQL, Rust, Julia, Clojure) rendered with the palette via highlight.js. The HTML inlines the source so it works straight from `file://` with no local server.

## The palette

| Role | Hex | Notes |
|---|---|---|
| Background | `#202020` | Dark slate, not pitch black |
| Foreground | `#cccccc` | Light grey |
| Strings | `#aadddd` | Pale aqua - the signature |
| Keywords | `#aaeecc` | Pale mint |
| Functions/types/tags | `#aaccff` | Pale blue |
| Atoms/constants | `#ccaaff` | Pale lavender |
| Comments | `#99aacc` | Muted blue-grey, italic |
| Brackets (depth 1-6) | `#00ff00` `#00ff7f` `#00ffff` `#836fff` `#ff00ff` `#9b30ff` | Bright pure colours, cycling |

The full mapping (incl. ANSI palette, diff tones, diagnostics) lives in [`seed/palette.yaml`](seed/palette.yaml).

## Adding a new tool

See [`CLAUDE.md`](CLAUDE.md) for the process. The seed is canonical; new implementations derive from it. Synthesised colours need a recorded reason.

## Source

The original Light Table theme: [`LightTable/LightTable/.../themes/default.css`](https://github.com/LightTable/LightTable/blob/develop/deploy/core/css/themes/default.css).

## License

[MIT](LICENSE), matching the upstream Light Table licence. The LICENSE file carries both copyright notices: Kodowa, Inc. & Light Table contributors (2014) for the original theme, and Dmitry Vorobiov (2026) for this port.
