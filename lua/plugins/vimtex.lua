return {
    "lervag/vimtex",
    lazy = false,     -- we don't want to lazy load VimTeX

    init = function()
    -- VimTeX configuration goes here, e.g.
    vim.g.vimtex_compiler_latexmk = {
      aux_dir = '',
      out_dir = '',
      callback = 1,
      continuous = 1,
      -- executable = 'latexmk',
      executable = 'xelatex',
      hooks = {},
      options = {
        '-verbose',
        '-file-line-error',
        '-synctex=1',
        '-interaction=nonstopmode',
        '--shell-escape'
      },
    }
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_quickfix_mode = 0
    end
}
