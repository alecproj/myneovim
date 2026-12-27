return {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    ft = { "markdown" },
    opts = {
        enabled = false,
        render_modes = true,
    },
    keys = {
        {
            "<leader>mr",
            "<cmd>RenderMarkdown toggle<CR>",
            desc = "Toggle Markdown rendering",
        },
    },
}
