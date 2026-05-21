return {
    "navarasu/onedark.nvim",
    opts = function()
        require('onedark').setup{
            transparent = true,
            lualine = {
                transparent = true,
            },
            colors = {
                fg = '#ffffff',
                grey = '#a7aab0',
            },
            highlights = {
                NormalFloat = { bg = 'NONE'},
                FloatBorder = {fg = '$cyan', bg = 'NONE'},
                NeoTreeFloatTitle = {fg = '$red'},
                NeoTreeTabInactive = {fg = '$grey', bg = 'NONE'},
                NeoTreeTabActive = {fg = '$fg', bg = 'NONE'},
                NeoTreeDirectoryName = {fg = '$cyan'},
                NeoTreeDirectoryIcon = {fg = '$cyan'},
                NeoTreeTabSeparatorInactive = {fg = '$grey', bg = 'NONE'},
                NeoTreeTabSeparatorActive = {fg = '$grey', bg = 'NONE'},
                BufferLineSeparator = {fg = '$grey', bg = 'NONE'},
            },
        }
    end,
    config = function ()
        require("onedark").load()
    end,
}

