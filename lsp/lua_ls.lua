return {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
				-- We need to override default and set this to false, to enable support for Neovim's runtime files
				-- when open first buffer https://www.reddit.com/r/neovim/comments/1qfidjn/lazydev_now_working/
				pathStrict = false, -- This is where magic happens
			},
			workspace = {
				checkThirdParty = false,
				ignoreDir = {},
			},
			telemetry = {
				enable = false,
			},
		},
	},
}
