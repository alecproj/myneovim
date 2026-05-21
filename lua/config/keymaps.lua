-- LSP
vim.keymap.set('n', '<leader>ld', vim.diagnostic.setloclist)
vim.keymap.set('n', '<leader>lD', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)
        -- Enable completion triggered by <c-x><c-o>
        vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

        local opts = {buffer = ev.buf}
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
        vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
        -- vim.keymap
        --     .set('n', '<Leader>sa', vim.lsp.buf.add_workspace_folder, opts)
        -- vim.keymap.set('n', '<Leader>sr', vim.lsp.buf.remove_workspace_folder,
        --                opts)
        -- vim.keymap.set('n', '<Leader>sl', function()
        --     print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        -- end, opts)
        -- vim.keymap.set('n', '<Leader>D', vim.lsp.buf.type_definition, opts)
        vim.keymap.set('n', '<Leader>lr', vim.lsp.buf.rename, opts)
        vim.keymap.set({'n', 'v'}, '<Leader>la', vim.lsp.buf.code_action, opts)
        -- vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<Leader>lf", function()
            vim.lsp.buf.format({ async = true })
        end, opts)
    end
})


-- Neotree
vim.keymap.set('n', '<leader>nf', '<Cmd>Neotree float<CR>')
vim.keymap.set('n', '<leader>nl', '<Cmd>Neotree toggle left<CR>')


-- Telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
vim.keymap.set('n', '<leader>fb', builtin.buffers, {})
vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})
vim.keymap.set('n', '<leader>fw', builtin.grep_string, {})

vim.keymap.set('n', '<leader>ls', builtin.lsp_document_symbols, {})
vim.keymap.set('n', 'gd', builtin.lsp_definitions,
                {noremap = true, silent = true})
vim.keymap.set('n', '<leader>gr', builtin.lsp_references,
                {noremap = true, silent = true})


-- Bufferline
vim.keymap.set('n', '<leader>x', '<Cmd>BufferLinePickClose<CR>')
vim.keymap.set('n', '<leader>X', '<Cmd>BufferLineCloseRight<CR>')
vim.keymap.set('n', '<Tab>', '<Cmd>BufferLineCycleNext<CR>')
vim.keymap.set('n', '<S-Tab>', '<Cmd>BufferLineCyclePrev<CR>')
vim.keymap.set('n', '<leader>bs', '<Cmd>BufferLineSortByTabs<CR>')


-- Clipboard
vim.keymap.set('v', '<C-c>', '"+y<CR>')
vim.keymap.set('n', '<C-v>', '"+p<CR>')


-- Terminal
vim.keymap.set('n', '<leader>tf', ':ToggleTerm direction=float<CR>')
vim.keymap.set('n', '<leader>th', ':ToggleTerm direction=horizontal<CR>')


-- Leap
vim.keymap.set({'n', 'x', 'o'}, 's',  '<Plug>(leap-forward)')
vim.keymap.set({'n', 'x', 'o'}, 'S',  '<Plug>(leap-backward)')
vim.keymap.set({'n', 'x', 'o'}, 'gs', '<Plug>(leap-from-window)')

-- VimTex
vim.keymap.set('n', '<localleader>ls', '<plug>(vimtex-stop)')
vim.keymap.set('n', '<localleader>lS', '<plug>(vimtex-stop-all)')
vim.keymap.set('n', '<localleader>lk', '<plug>(vimtex-compile-ss)')


-- Compiler
vim.api.nvim_set_keymap('n', '<F6>', "<cmd>CompilerOpen<cr>", { noremap = true, silent = true })
-- Redo last selected option
vim.api.nvim_set_keymap('n', '<F7>', "<cmd>CompilerStop<cr>", { noremap = true, silent = true })
-- Toggle compiler results
vim.api.nvim_set_keymap('n', '<C-Space>', "<cmd>CompilerToggleResults<cr>", { noremap = true, silent = true })

-- Debugger
-- vim.keymap.set('n', 'B', '<cmd>DapToggleBreakpoint<CR>')
-- vim.keymap.set('n', 'D', '<cmd>DapContinue<CR>')
-- vim.keymap.set('n', 'T', '<cmd>DapTerminate<CR>')
-- vim.keymap.set('n', '<C-n>', '<cmd>DapStepOver<CR>')
-- vim.keymap.set('n', '<C-i>', '<cmd>DapStepInto<CR>')

vim.keymap.set("n", "D", function() require("dap").continue() end)
vim.keymap.set("n", "<C-n>", function() require("dap").step_over() end)
vim.keymap.set("n", "<C-s>", function() require("dap").step_into() end)
-- vim.keymap.set("n", "<C>", function() require("dap").step_out() end)
vim.keymap.set("n", "B", function() require("dap").toggle_breakpoint() end)
vim.keymap.set("n", "T", '<cmd>DapTerminate<CR>')

-- GitSigns
vim.keymap.set('n', 'gn', '<cmd>Gitsigns next_hunk<CR>')
vim.keymap.set('n', 'gp', '<cmd>Gitsigns prev_hunk<CR>')
vim.keymap.set('n', 'gb', '<cmd>Gitsigns blame_line<CR>')
vim.keymap.set('n', 'gr', '<cmd>Gitsigns reset_hunk<CR>')
vim.keymap.set('n', '<leader>d', '<cmd>Gitsigns preview_hunk<CR>')

-- Other
vim.keymap.set('n', '<leader>w', ':w<CR>')
vim.keymap.set('n', '<leader>q', ':q<CR>')
vim.keymap.set('n', '<leader>wq', ':wq<CR>')
vim.keymap.set('i', 'jj', '<Esc>')
vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')

-- Langmapper
local function escape(str)
  -- You need to escape these characters to work correctly
  local escape_chars = [[;,."|\]]
  return vim.fn.escape(str, escape_chars)
end

-- opencode
vim.keymap.set({ "n", "x" }, "<leader>oa", function() require("opencode").ask("@this: ", { submit = true }) end, { desc = "Ask opencode…" })
vim.keymap.set({ "n", "x" }, "<leader>ox", function() require("opencode").select() end,                          { desc = "Execute opencode action…" })
vim.keymap.set({ "n", "t" }, "<leader>oo", function() require("opencode").toggle() end,                          { desc = "Toggle opencode" })

vim.keymap.set({ "n", "x" }, "<leader>or",  function() return require("opencode").operator("@this ") end,        { desc = "Add range to opencode", expr = true })
vim.keymap.set("n",          "<leader>ol", function() return require("opencode").operator("@this ") .. "_" end, { desc = "Add line to opencode", expr = true })

-- opencode terminal
vim.keymap.set("t", "<C-x>", [[<C-\><C-n>]])
vim.keymap.set("n", "<C-h>", [[<C-w>h]])
vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]])
vim.keymap.set("n", "<C-l>", [[<C-w>li]])


-- Recommended to use lua template string
local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm]]
local ru = [[ёйцукенгшщзхъфывапролджэячсмить]]
local en_shift = [[~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]
local ru_shift = [[ËЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]

vim.opt.langmap = vim.fn.join({
    -- | `to` should be first     | `from` should be second
    escape(ru_shift) .. ';' .. escape(en_shift),
    escape(ru) .. ';' .. escape(en),
}, ',')

require('langmapper').map('i', 'jj', '<Esc>')

