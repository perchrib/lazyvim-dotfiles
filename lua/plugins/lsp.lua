return {
	"folke/lazydev.nvim",
	ft = "lua", -- only load on lua files
	opts = {
		library = {
			-- See the configuration section for more details
			-- "lazy.nvim",
			-- It can also be a table with trigger words / mods
			-- Only load luvit types when the `vim.uv` word is found
			{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			-- Only load the lazyvim library when the `LazyVim` global is found
			{ path = "LazyVim", words = { "LazyVim" } },
			{ path = "Snacks", words = { "Snacks" } },
		},
	},
}
