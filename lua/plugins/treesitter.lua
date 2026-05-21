return {
    "nvim-treesitter/nvim-treesitter",
    enabled = true,
    config = function ()
        require("nvim-treesitter.configs").setup{
            ensure_installed = { "c", "cpp", "lua", "cpp", "python", "javascript", "markdown", "html", "bash", "latex" },

	    	sync_install = false,
	    	auto_install = true,
	    	highlight = {
	    		enable = true,
	    	},
        }
    end,
}
