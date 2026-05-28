# Neovim Keymaps

> Auto-generated from custom Neovim keymaps.
> Do not edit manually. Run `make keymaps` to regenerate.

## Leader keymaps

### Core

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>h` | Clear search highlight |
| Normal | `<leader>q` | Quit window |
| Normal | `<leader>w` | Save file |
| Normal | `<leader>wq` | Save and quit |

### Files / Search

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>fE` | Neo-tree left |
| Normal | `<leader>fb` | Find buffers |
| Normal | `<leader>fe` | Neo-tree float |
| Normal | `<leader>ff` | Find files |
| Normal | `<leader>fg` | Live grep |
| Normal | `<leader>fh` | Help tags |
| Normal | `<leader>fs` | Document symbols |
| Normal | `<leader>fw` | Grep word under cursor |

### Buffers

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>bC` | Close buffers to the right |
| Normal | `<leader>bb` | Find buffers |
| Normal | `<leader>bc` | Pick buffer to close |
| Normal | `<leader>bn` | Next buffer |
| Normal | `<leader>bp` | Previous buffer |
| Normal | `<leader>bs` | Sort buffers by tabs |

### Git

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>gN` | Previous git hunk |
| Normal | `<leader>gb` | Git blame line |
| Normal | `<leader>gn` | Next git hunk |
| Normal | `<leader>gp` | Preview git hunk |
| Normal | `<leader>gr` | Reset git hunk |

### LSP / Diagnostics

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>lD` | Open diagnostic float |
| Normal | `<leader>ld` | Diagnostics to location list |
| Normal | `<leader>lf` | Format buffer |
| Normal | `<leader>ln` | Rename symbol |
| Normal / Visual | `<leader>la` | Code action |

### Debug / DAP

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>dO` | DAP step out |
| Normal | `<leader>dT` | DAP terminate all |
| Normal | `<leader>db` | DAP toggle breakpoint |
| Normal | `<leader>dc` | DAP continue |
| Normal | `<leader>di` | DAP step into |
| Normal | `<leader>do` | DAP step over |
| Normal | `<leader>dt` | DAP terminate |

### Terminal / Tasks

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>tf` | Toggle terminal float |
| Normal | `<leader>th` | Toggle terminal horizontal |
| Normal | `<leader>to` | Compiler open |
| Normal | `<leader>tr` | Compiler redo |
| Normal | `<leader>tt` | Compiler results |

### LaTeX / VimTeX

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>xS` | VimTeX stop all |
| Normal | `<leader>xk` | VimTeX compile single-shot |
| Normal | `<leader>xs` | VimTeX stop |

### AI / opencode

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>aa` | Ask opencode |
| Normal | `<leader>al` | Add line to opencode |
| Normal | `<leader>ao` | Toggle opencode |
| Normal | `<leader>ar` | Add range to opencode |
| Normal | `<leader>ax` | Execute opencode action |

### Clipboard

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>p` | Paste from system clipboard |
| Visual | `<leader>y` | Yank to system clipboard |
| Visual | `<leader>y` | Yank to system clipboard |

## Non-leader keymaps

### Buffers

| Mode | Key | Action |
|---|---|---|
| Normal | `<S-Tab>` | Previous buffer |
| Normal | `<Tab>` | Next buffer |

### LSP / Diagnostics

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-k>` | Signature help |
| Normal | `K` | Hover documentation |
| Normal | `[d` | Previous diagnostic |
| Normal | `]d` | Next diagnostic |
| Normal | `gD` | Go to declaration |
| Normal | `gd` | Go to definition |
| Normal | `gi` | Go to implementation |
| Normal | `gr` | Go to references |

### Debug / DAP

| Mode | Key | Action |
|---|---|---|
| Normal | `<F10>` | DAP step over |
| Normal | `<F11>` | DAP step into |
| Normal | `<F12>` | DAP step out |
| Normal | `<F5>` | DAP continue |
| Normal | `<F9>` | DAP toggle breakpoint |

### Leap

| Mode | Key | Action |
|---|---|---|
| Normal | `S` | Leap backward |
| Normal | `gs` | Leap from window |
| Normal | `s` | Leap forward |

### Window / Terminal

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-H>` | Window left |
| Normal | `<C-L>` | Window right |
| Terminal | `<C-H>` | Terminal window left |
| Terminal | `<C-L>` | Terminal window right |

