return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			omnisharp = false, -- this prevents LazyVim from re-enabling it
			csharpier = false,
		},
	},
}
