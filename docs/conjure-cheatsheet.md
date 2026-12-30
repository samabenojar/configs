# Conjure and REPL (Racket, HtDP)

Keys are under `<leader>e`; leader is Space. They work in `.rkt` buffers.

## Daily loop

1. Open a `.rkt` file. The REPL starts and enters the file's module.
2. Edit, then save. Saving reloads the definitions.
3. Put the cursor in a form and press `<leader>eee`.

## Evaluate

| Key | Evaluates |
| --- | --- |
| `<leader>eee` | Form at the cursor |
| `<leader>eer` | Outermost form |
| `<leader>eew` | Word at the cursor |
| `<leader>eE` (visual) | Selection |
| `<leader>eE` + motion | Text covered by the motion |
| `<leader>eem` + mark | Form at that mark |
| `<leader>eep` | Previous evaluation, again |
| `<leader>ee!` | Form at the cursor, replacing it with the result |
| `<leader>eece` / `eecr` / `eecw` | Form / outermost form / word, with the result added as a comment |

## Log

| Key | Action |
| --- | --- |
| `<leader>elv` / `els` / `elt` | Open in a vertical split / horizontal split / tab |
| `<leader>ele` | Open in the current window |
| `<leader>elh` | Open the floating window (HUD) |
| `<leader>elg` | Toggle the log |
| `<leader>elq` | Close all visible log windows |
| `<leader>ell` | Jump to the latest entry |
| `<leader>elr` / `elR` | Soft / hard reset |

## REPL

| Key | Action |
| --- | --- |
| `<leader>ecs` / `ecS` | Start / stop |
| `<leader>eei` | Interrupt a running evaluation (for example, endless recursion) |
| `K` | Documentation for a built-in (opens a browser; nothing for your own functions) |
| `Ctrl-]` | Jump to a definition (language server, not Conjure) |

## Run and test (outside the REPL)

| Key | Action |
| --- | --- |
| `<leader>rr` | Run the file (`racket file.rkt`) |
| `<leader>t` | Run its tests (`raco test file.rkt`) |

## HtDP limits

- `<leader>eeb` (evaluate buffer) errors on function definitions: the teaching languages do not allow them in the REPL.
- `<leader>eef` (evaluate file) does not refresh definitions. Save instead.
- If the REPL gets into a bad state: `<leader>ecS`, then `<leader>ecs`.
