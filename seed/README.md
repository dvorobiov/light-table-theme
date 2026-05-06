# Seed

`palette.yaml` is the canonical source of truth for the Light Table theme. Every implementation in `implementations/<tool>/` derives its colours from this file.

## Structure

- `base` - editor surfaces: background, foreground, cursor, selection, panels, borders.
- `syntax` - token-level colours by semantic role (string, keyword, function, constant, etc.).
- `brackets` - rainbow-paren depth cycle for languages with deep nesting.
- `ansi` - terminal 16-colour palette.
- `diff` - VCS gutter and diff-view tones.
- `diagnostics` - LSP/linter severity tones.

## Editing rules

- **Do not introduce new colours** without updating this file. Implementations should reuse seed values, derive from them (lighten, mix, alpha), or call out synthesis explicitly with a comment.
- **Synthesised colours** (yellows, ANSI fillers) are commented in this file. Changes need a recorded reason.
- **Hex format** is `#rrggbb`, lowercase, full 6 digits. No CSS shorthand.

See the top-level `CLAUDE.md` for the process of generating a new tool implementation from this seed.
