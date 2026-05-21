return {
    "xiyaowong/transparent.nvim",
    lazy = false,
    enabled = true,
    config = function ()
        require("transparent").setup({
            extra_groups = {"NeoTreeFloatBorder"},
        })
    end,
}
