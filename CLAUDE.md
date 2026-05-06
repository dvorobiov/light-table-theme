# Adding a new tool implementation

This repo defines the Light Table "default" theme as a single canonical seed (`seed/palette.yaml`) and ports it to specific tools (`implementations/<tool>/`). When adding a new tool, follow this process.

## Process

### 1. Read the seed first

`seed/palette.yaml` is the single source of truth. Every colour in every implementation comes from there. Do not introduce new colours - if the target tool's theme schema requires a value the seed does not provide, derive it from existing seed colours (mix, lighten, alpha-blend) and document the derivation in a comment in the implementation file.

### 2. Find the target tool's theme schema

Locate the official documentation for the tool's theme format. Capture:

- Required keys (must be set or the theme is invalid).
- Supported styling (italic, bold, underline, font-weight, background highlights, undercurl).
- Token model (semantic-name based, scope/selector based, or both).
- File location and format (JSON, YAML, Lua, EDN, TOML, CSS, etc.).
- How users install/select the theme.

### 3. Map the seed onto the schema

Use this priority order:

1. **Direct mapping.** Where the seed key matches a schema concept exactly, use it as-is. `syntax.string` → tool's "string" colour.
2. **Inheritance.** Where the schema is more granular than the seed, propagate the parent. If the schema has `string`, `string.escape`, `string.regex`, and the seed has only `string`, all three inherit from `seed.syntax.string`. Optionally specialise (e.g. use `seed.syntax.string_escape` for escapes).
3. **Synthesis.** Where the schema needs colours the seed does not provide (UI chrome shades, secondary backgrounds, alpha overlays), derive them from `seed.base.background` and `seed.base.foreground` rather than introducing new hues.

### 4. Write the implementation file

Place at `implementations/<tool>/<filename>` matching the tool's expected layout.

- Open with a comment block naming the source seed file and the original Light Table theme.
- Group entries by purpose (UI, syntax, diagnostics, terminal, etc.).
- Comment any synthesised colour with the derivation: `# = base.background lightened 10%` or `# SYNTHESISED muted yellow, no source in seed`.

### 5. Update the top-level `README.md`

Add a row to the implementations table with the file path and a one-line install instruction.

### 6. Update `examples/index.html` if relevant

If the new tool covers a syntax category not already shown in the examples page, add a new sample file under `examples/` and a section to the HTML.

## Rules

- **Cool palette only.** Light Table's identity is cool-toned: greens, blues, cyans, violets, low-saturation pastels. Yellows are explicitly synthesised cool-tinted (`#ccc88a`, `#e6d77a`) to fill ANSI requirements without breaking the aesthetic. No new warm hues.
- **Background is `#202020`.** Dark slate, not pitch black. Foreground is `#cccccc`, not pure white.
- **Strings, keywords, defs, atoms, comments keep their seed colours.** These are the recognisable Light Table signature: pale aqua strings, mint keywords, pale-blue defs, lavender atoms, blue-grey italic comments.
- **Rainbow brackets are the spine.** For any tool that supports bracket-pair colourisation, wire up the `brackets.depth_*` cycle. This is what carries Lisp-family languages visually.
- **Numbers and default text are intentionally low-contrast.** They sit at `#cccccc` against `#202020`. Do not lift them.
- **Active line is `#303030`.** Subtle, not loud.
- **Italic comments.** Where the schema allows, comments are italic.
- **Document synthesised values.** Every colour not directly from the seed needs a comment naming the derivation.

## Seed structure

`seed/palette.yaml` has these top-level groups:

- `base` - editor surfaces (bg, fg, cursor, selection, panels, borders).
- `syntax` - token-level colours by semantic role.
- `brackets` - rainbow-paren depth cycle (depth_1 through depth_6, plus mismatched).
- `ansi` - terminal 16-colour palette (slot 0-15 by named role).
- `diff` - VCS gutter and diff-view tones.
- `diagnostics` - LSP/linter severity tones.
- `notes` - design rules, repeated as a checklist.

Read the file directly before starting any new implementation; the comments in it are part of the spec.

## Reference implementations

- `implementations/ghostty/config` - terminal, ANSI palette only, simplest port.
- `implementations/zed/light-table.json` - editor JSON with full UI + syntax mapping.
- `implementations/nvim/colors/lighttable.lua` - colorscheme covering legacy syntax groups, tree-sitter `@`-prefixed groups, LSP semantic tokens, diagnostics, and common plugin groups (gitsigns, telescope, rainbow-delimiters).

These three together cover the schemas you are likely to encounter (key-value config, JSON, Lua DSL). Use them as templates.

## When in doubt

- Open `examples/index.html` after writing the implementation. If the look matches the reference page, the mapping is right. If not, identify which token class is wrong and fix the mapping in the new implementation file.
- Do not modify `seed/palette.yaml` to make a single tool look right. The seed is authoritative. If you find the seed itself is wrong, update it and propagate to all implementations consistently.
