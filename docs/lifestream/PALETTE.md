# Lifestream palette

One Materia-based palette drives the Neovim colourscheme, the omp theme, and the terminal palettes. Single source of truth: `nvim/.config/nvim/lua/lifestream/palette.lua`. `check-palette.lua` asserts the omp theme and terminal files match it.

## Palette

| key | hex | role |
|---|---|---|
| bg | `#111820` | Normal |
| bg_dim | `#0E141A` | inactive window background (solid mode) |
| surface | `#162129` | cursorline, statusline, sidebars |
| float | `#1B2830` | popups, floats, menus |
| sel | `#28434A` | Visual, menu selection |
| border | `#30454D` | borders, separators |
| border_muted | `#25373E` | indent guides, faint rules |
| dim | `#5B7578` | line numbers, ANSI 8, `thinkingOff` |
| muted | `#718A8C` | comments, muted foreground |
| fg_dim | `#A9BDBD` | punctuation, operators, secondary text |
| fg | `#D9E6E5` | primary foreground |
| green | `#83D6A2` | Magic |
| blue | `#82B9EB` | Support |
| purple | `#C5A0EA` | Independent |
| yellow | `#E8CA82` | Command |
| red | `#E58D99` | Summon |

Bright variants and cyan (`#9DE3B6`, `#9CCBF2`, `#D6BAF2`, `#F2DA9E`, `#F0A8B1`, `#7FD1CE`, `#9FE0DE`, `#EEF6F5`) exist for ANSI slots only and are never used for syntax.

ANSI 0 to 15: `#1B2830 #E58D99 #83D6A2 #E8CA82 #82B9EB #C5A0EA #7FD1CE #D9E6E5 #5B7578 #F0A8B1 #9DE3B6 #F2DA9E #9CCBF2 #D6BAF2 #9FE0DE #EEF6F5`. Terminal background `#111820`, foreground `#D9E6E5`, cursor `#83D6A2`, selection `#28434A`.

## Contrast

`contrast = "high"` or `"low"` adjusts these keys only.

| key | normal | high | low |
|---|---|---|---|
| muted | `#718A8C` | `#8AA3A4` | `#64797B` |
| dim | `#5B7578` | `#6E888B` | `#4D6467` |
| border | `#30454D` | `#3F5A63` | `#2A3D44` |
| sel | `#28434A` | `#315460` | `#223A40` |
| fg_dim | `#A9BDBD` | `#BCCFCE` | `#98ACAC` |

## Semantic assignment

The same mapping applies in every language and in the omp syntax tokens.

| colour | owns |
|---|---|
| green | strings, escapes, regexps, characters, properties, fields, object keys, attributes, tag attributes, markup raw text, snippets |
| blue | functions, methods, function calls, builtin and macro functions |
| purple | keywords and control flow (all `@keyword.*` except exception), import, return, keyword operators |
| yellow | types, constants, numbers, booleans, constructors, enum members, tag names |
| red | syntax: `@keyword.exception*` and legacy `Exception` only. Annotation (not measured): `@comment.error`, `@diff.minus`. Non-syntax (not measured): diagnostics errors, `ErrorMsg`, `Error`, `Removed`, diff deletions, Git sign deletions, Oil, Mason, and Snacks error and delete states |
| neutral | variables, parameters, namespaces, punctuation and operators (`fg_dim`), comments (`muted`), everything else (`fg`) |

Semantic-token groups (`@lsp.type.*`) link to the same Tree-sitter captures, and `@lsp.type.variable` is cleared so the Tree-sitter capture shows through.

## omp mapping

Theme file: `omp/.omp/agent/themes/lifestream.json`.

Context meter (the harness fixes the thresholds: normal below 50%, `warning` from 50%, `thinkingHigh` from 70%, `error` from 90%; only the colours are themeable):

| context used | token | colour |
|---|---|---|
| below 50% | `statusLineContext` | green |
| 50% and above | `warning` | yellow |
| 70% and above | `thinkingHigh` | purple |
| 90% and above | `error` | red |

### Prompt and conversation hierarchy

| surface | tokens | result |
|---|---|---|
| Active prompt editor | frame colour is chosen by the harness, not a fixed theme token (see below); text `text` = `#D9E6E5`; no fill in the default `box` shape | unfilled frame, typed text in primary foreground |
| Submitted user message | `userMessageBg` = `#1B2830` (float), `userMessageText` = `#D9E6E5` | filled block |
| Agent response | `assistantMessageText` = `#D9E6E5`, no background token | terminal background |
| Thinking text | `thinkingText` = muted, italic (set by the renderer) | muted italic |
| Status line | `statusLineBg` = `#162129`, context meter ladder above | unchanged |

The harness draws the live editor frame in the colour of the current mode or thinking level (`bashMode`, `pythonMode`, `btwMode`, vim modes, otherwise `thinkingOff` to `thinkingMax`). The theme has no separate editor-border token, so the frame is Support Blue at medium thinking (the default role model level) and follows the thinking ladder at other levels. Forcing it to blue would mean changing the thinking colours, which are kept as they are. `accent` and `borderAccent` do not colour the box-shape editor frame; `accent` drives agent names and the filled composer shapes (`field`, `rail`), and `borderAccent` drives compaction and delegation cards, so neither is changed.

Named sessions override the thinking-level frame colour: once a session has a name, the harness colours the editor frame with a hue derived from that name (and the accent), whatever the thinking level. Bash, Python, btw, and vim modes still take precedence over both.

### Fenced code blocks

| part | how the renderer colours it | theme control |
|---|---|---|
| Opening and closing fences, including the language label (` ```python `) | one string coloured by `mdCodeBlockBorder` | `mdCodeBlockBorder` = `#A9BDBD` (was `border`, too dim) |
| Body of a block whose language has a highlighter (`python`, `bash`, and so on) | syntax tokens (`syntaxKeyword`, `syntaxString`, ...) | unchanged Materia syntax colours; `syntaxComment` stays muted |
| Body of `text`, an unknown language, or no language | emitted with no colour at all, so the terminal's default foreground shows | none |
| Block background | not painted | none |

`mdCodeBlock` is not used for fenced bodies. The terminal default foreground therefore has to be `#D9E6E5` for plain blocks to read correctly; the Lifestream terminal palettes in `terminal/` set it. The theme cannot give code blocks a `#1B2830` background, because the renderer has no background token for them. Advisor notes are plain text lines in `customMessageText` (`#D9E6E5`) with no fence handling, so they need no change.

Thinking levels escalate by rarity: off `dim`, minimal `muted`, low green, medium blue, high purple, xhigh yellow, max red. Modes: bash green, python yellow, btw purple. Subagent colours use blue, purple, yellow, and three ANSI-adjacent hues; red and green stay reserved for status and accent.

## Measured distribution

The Materia percentages are measurements, not quotas. Mappings are identical across languages; skew is reported and never corrected by recolouring. The 5% red target applies to syntax tokens only.

Targets: green 40, blue 25, purple 18, yellow 12, red 5. Inputs: `samples/sample.py`, `sample.lua`, `sample.sh`, `sample.sql`, `preview.py`. Tree-sitter only, no language server. Reproduce with `nvim --headless -l docs/lifestream/analyze.lua <files>`.

```
lua
  colour  target  tokens%  chars%  delta (chars)
  green       40     20.8    31.2  -8.8
  blue        25     16.7    20.6  -4.4
  purple      18     44.2    42.4  +24.4
  yellow      12     18.3     5.9  -6.1
  red          5      0.0     0.0  -5.0
python
  colour  target  tokens%  chars%  delta (chars)
  green       40     23.7    33.7  -6.3
  blue        25     18.3    19.3  -5.7
  purple      18     20.4    14.1  -3.9
  yellow      12     33.9    29.7  +17.7
  red          5      3.8     3.2  -1.8
sh
  colour  target  tokens%  chars%  delta (chars)
  green       40     31.5    39.0  -1.0
  blue        25     21.9    19.5  -5.5
  purple      18     15.1    13.9  -4.1
  yellow      12     31.5    27.6  +15.6
  red          5      0.0     0.0  -5.0
sql
  colour  target  tokens%  chars%  delta (chars)
  green       40     34.7    51.6  +11.6
  blue        25      5.6     7.4  -17.6
  purple      18     34.7    26.8  +8.8
  yellow      12     25.0    14.2  +2.2
  red          5      0.0     0.0  -5.0

== Aggregate ==
colour  target  tokens%  chars%  delta (chars)
green       40     25.9    36.7  -3.3
blue        25     16.4    17.8  -7.2
purple      18     28.2    22.4  +4.4
yellow      12     27.9    21.6  +9.6
red          5      1.6     1.5  -3.5
other chromatic: 0 tokens, 0 chars; neutral: 641 tokens, 1779 chars; annotation: 0 tokens, 0 chars
```

Why each language skews:

- **python**: yellow-heavy. Type hints (`str`, `float`, `Optional`), builtin types, `UPPER_CASE` constants, numbers, and `None`/`True` all belong to yellow. Red is exactly the `try/except/finally/raise` keywords.
- **lua**: purple-heavy. `local`, `function`, `if`, `for`, `end`, and `return` are most of the keyword tokens, and Lua code has few type names. Table braces carry the `@constructor` capture, so they render yellow; this follows the capture-name mapping and is not overridden. No exception keywords exist in Lua (`pcall` is a call), so red is 0.
- **sh**: yellow-heavy. Uppercase variable names (`SRC`, `DEST`, `KEEP`) are `@constant`. Red is 0 because the shell grammar has no exception keywords.
- **sql**: purple and green over target, blue under. Uppercase keywords dominate the tokens, column and alias names are `@variable.member` (green), and queries make few function calls. Red is 0.

Refinement review: every red syntax token resolved to `@keyword.exception*`, and no capture contradicted the semantic assignment table, so no mapping was changed.

## Measurement method

The analyser resolves the colour Neovim paints for each character by mirroring `vim.treesitter.highlighter` (capture range after `#offset!`, intersection with each tree's included regions, priority, per-tree subpriority). `validate-analyzer.sh` proves the match against the real rendered screen (tmux truecolor capture) on `samples/oracle.lua` and `samples/oracle.md`. The Markdown fixture includes injected Lua and Python blocks and a multi-line inline code span inside a block quote; without region clipping it fails.
