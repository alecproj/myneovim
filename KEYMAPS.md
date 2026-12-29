# Neovim Keymaps

> Auto-generated from custom Neovim keymaps.
> Do not edit manually. Run `make keymaps` to regenerate.

## Leader keymaps

### Core

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>/` | Open keymap cheatsheet |
| Normal | `<leader>W` | Save and quit |
| Normal | `<leader>h` | Clear search highlight |
| Normal | `<leader>q` | Quit window |
| Normal | `<leader>w` | Save file |

### Files / Search

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>fE` | Neo-tree left |
| Normal | `<leader>fS` | Workspace symbols |
| Normal | `<leader>fb` | Recent file buffers (MRU) |
| Normal | `<leader>fe` | Neo-tree float |
| Normal | `<leader>ff` | Find files |
| Normal | `<leader>fg` | Live grep |
| Normal | `<leader>fh` | Help tags |
| Normal | `<leader>fo` | Toggle file outline |
| Normal | `<leader>fs` | Document symbols |
| Normal | `<leader>ft` | Find project TODO comments |
| Normal | `<leader>fw` | Grep word under cursor |

### Buffers

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>b<` | Move buffer left |
| Normal | `<leader>b>` | Move buffer right |
| Normal | `<leader>bC` | Close saved buffers to the right |
| Normal | `<leader>bb` | Recent file buffers (MRU) |
| Normal | `<leader>bc` | Pick buffer to close |
| Normal | `<leader>bd` | Close saved buffer |
| Normal | `<leader>bi` | Pin or unpin buffer |
| Normal | `<leader>bn` | Next buffer |
| Normal | `<leader>bp` | Previous buffer |
| Normal | `<leader>bs` | Sort buffers by tabs |

### Project tags

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>1` | Select project tag 1 |
| Normal | `<leader>2` | Select project tag 2 |
| Normal | `<leader>3` | Select project tag 3 |
| Normal | `<leader>4` | Select project tag 4 |
| Normal | `<leader>5` | Select project tag 5 |
| Normal | `<leader>aa` | Add or remove project tag |
| Normal | `<leader>al` | List project tags |

### Sessions

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>sl` | Load directory session |
| Normal | `<leader>ss` | Save directory session |

### Git / Definition

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>gN` | Previous git hunk |
| Normal | `<leader>gb` | Git blame line |
| Normal | `<leader>gd` | Go to definition |
| Normal | `<leader>gf` | Diff file against index |
| Normal | `<leader>gn` | Next git hunk |
| Normal | `<leader>gp` | Preview git hunk |
| Normal | `<leader>gr` | Confirm reset of saved hunk |
| Normal | `<leader>gs` | Stage or unstage current hunk |

### LSP / Diagnostics

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>lD` | Open diagnostic float |
| Normal | `<leader>la` | Code action |
| Normal | `<leader>lb` | Buffer diagnostics |
| Normal | `<leader>lc` | Toggle code context |
| Normal | `<leader>ld` | Diagnostics to location list |
| Normal | `<leader>lf` | Format buffer |
| Normal | `<leader>lh` | Switch source/header |
| Normal | `<leader>li` | Incoming calls |
| Normal | `<leader>ln` | Rename symbol |
| Normal | `<leader>lo` | Outgoing calls |
| Normal | `<leader>lp` | Workspace diagnostics |
| Select | `<leader>la` | Code action |
| Visual | `<leader>la` | Code action |

### Debug / DAP

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>dO` | DAP step out |
| Normal | `<leader>dT` | DAP terminate all |
| Normal | `<leader>db` | DAP toggle breakpoint |
| Normal | `<leader>dc` | DAP continue |
| Normal | `<leader>di` | DAP step into |
| Normal | `<leader>do` | DAP step over |
| Normal | `<leader>dp` | Debug Python file |
| Normal | `<leader>dt` | DAP terminate |

### Terminal / Tasks

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>ta` | Add terminal split |
| Normal | `<leader>tf` | Toggle terminal float |
| Normal | `<leader>th` | Toggle terminal split |
| Normal | `<leader>tn` | Name terminal |
| Normal | `<leader>to` | Compiler open |
| Normal | `<leader>tr` | Compiler redo |
| Normal | `<leader>ts` | Select terminal by name |
| Normal | `<leader>tt` | Compiler results |

### Markdown

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>mr` | Toggle Markdown rendering in buffer |

### Translation

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>uE` | Enter phrase RU to EN |
| Normal | `<leader>uR` | Enter phrase EN to RU |
| Normal | `<leader>ue` | Translate RU to EN |
| Normal | `<leader>ur` | Translate EN to RU |
| Normal | `<leader>ux` | Cancel translation |
| Visual | `<leader>ue` | Translate RU to EN |
| Visual | `<leader>ur` | Translate EN to RU |

### Clipboard

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>p` | Paste from system clipboard |
| Select | `<leader>y` | Yank to system clipboard |
| Visual | `<leader>y` | Yank to system clipboard |

### Comments

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>c` | Comment motion |
| Normal | `<leader>cl` | Comment line |
| Visual | `<leader>c` | Comment selection |

## Non-leader keymaps

### Core

| Mode | Key | Action |
|---|---|---|
| Insert | `jj` | Exit insert mode |
| Operator | `ic` | Comment chunk |
| Visual | `ic` | Comment chunk |

### Buffers

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-I>` | Jump forward |
| Normal | `<S-Tab>` | Previous buffer |
| Normal | `<Tab>` | Next buffer |

### LSP / Diagnostics

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-K>` | Signature help |
| Normal | `K` | Hover documentation |
| Normal | `[d` | Previous diagnostic |
| Normal | `[t` | Previous TODO comment |
| Normal | `]d` | Next diagnostic |
| Normal | `]t` | Next TODO comment |
| Normal | `gD` | Go to declaration |
| Normal | `gd` | Go to definition |
| Normal | `gi` | Go to implementation |
| Normal | `grr` | Go to references |
| Normal | `gy` | Go to type definition |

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
| Operator | `S` | Leap backward |
| Operator | `gs` | Leap from window |
| Operator | `s` | Leap forward |
| Visual | `S` | Leap backward |
| Visual | `gs` | Leap from window |
| Visual | `s` | Leap forward |

### Window / Terminal

| Mode | Key | Action |
|---|---|---|
| Normal | `<C-H>` | Window left |
| Normal | `<C-L>` | Window right |
| Normal | `<F3>` | Hide ToggleTerm |
| Normal | `<F4>` | New terminal |
| Normal | `<F6>` | Next terminal |
| Normal | `<F7>` | Previous terminal |
| Normal | `<F8>` | Confirm terminal shutdown |
| Terminal | `<C-\>` | Hide ToggleTerm |
| Terminal | `<F2>` | Enter terminal Normal mode |
| Terminal | `<F3>` | Hide ToggleTerm |
| Terminal | `<F4>` | New terminal |
| Terminal | `<F6>` | Next terminal |
| Terminal | `<F7>` | Previous terminal |
| Terminal | `<F8>` | Confirm terminal shutdown |

