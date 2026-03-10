return {
	"seblyng/roslyn.nvim",
	---@module 'roslyn.config'
	---@type RoslynNvimConfig
	ft = { "cs", "razor" },
	opts = {
		filewatching = "roslyn",
	},
	-- your configuration comes here; leave empty for default settings
	config = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "cs", "razor" },
			once = true, -- run only the first time this triggers
			callback = function(_)
				-- your one‑time command here
				print("This will run only the first time a C# or Razor file is opened!")
				if vim.g.roslyn_nvim_selected_solution == nil then
					vim.cmd("Roslyn target")
					vim.schedule(function()
						vim.cmd("wincmd w")
					end)
				end
			end,
		})

		vim.lsp.config("roslyn", {
			on_attach = function()
				print("This will run when the server attaches!")
			end,

			settings = {
				["csharp|inlay_hints"] = {
					csharp_enable_inlay_hints_for_implicit_object_creation = true,
					csharp_enable_inlay_hints_for_implicit_variable_types = true,
				},
				["csharp|code_lens"] = {
					dotnet_enable_references_code_lens = true,
				},
				["csharp|completion"] = {
					dotnet_show_completion_items_from_unimported_namespaces = true,
					dotnet_show_name_completion_suggestions = true,
				},
				["csharp|symbol_search"] = {
					dotnet_search_reference_assemblies = true,
				},
			},
		})
		local roslyn = require("roslyn")
		roslyn.setup()
	end,
}
