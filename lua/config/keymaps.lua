---@diagnostic disable: param-type-mismatch
-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
require("snacks")
local wk = require("which-key")
vim.keymap.set({ "n", "t" }, "<leader>ft", function()
	Snacks.terminal(nil, { cwd = LazyVim.root() })
end, { desc = "Terminal (Root Dir)" })

vim.keymap.set({ "n", "t", "v" }, "<leader>fT", function()
	local dir = vim.fn.expand("%:p:h")
	Snacks.terminal(nil, { cwd = dir })
end, { desc = "Terminal (CWD)" })

vim.keymap.set("n", "<leader>sq", ":Lazysql<CR>", { desc = "Open Lazysql" })

-- vim.keymap.set("i", "jj", "<ESC>")
vim.keymap.set("i", "jk", "<ESC>")
vim.keymap.set("i", "JK", "<ESC>$")
vim.keymap.set("n", "<leader>gd", ":CodeDiff<CR>")
wk.add({
	{
		"<leader>h",
		function()
			Snacks.dashboard()
		end,
		desc = "Dashboard",
		icon = "",
	},
	{
		"<leader>gd",
		function()
			require("codediff")
			vim.cmd("CodeDiff")
		end,
		desc = "Git Diff UI",
		icon = "",
	},
})
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Disable Copilot's default Tab mapping and set Shift-Tab to accept suggestionsg
-- vim.g.copilot_no_tab_map = true
-- vim.keymap.set("i", "<S-Tab>", 'copilot#Accept("\\<S-Tab>")', { expr = true, replace_keycodes = false })

-- Set focus inside Snacks picker if it's open, otherwise default to normal window navigation
local setFocusInsideSnacksPickerOrDefault = function(direction)
	local picker_list = Snacks.picker.get()
	local picker = picker_list and picker_list[1]

	if picker and picker.opts and picker.opts.source then
		if picker.opts.source == "explorer" then
			vim.cmd("wincmd " .. direction)
		elseif direction == "h" then
			Snacks.picker.actions.focus_list(picker)
		elseif direction == "l" then
			Snacks.picker.actions.focus_preview(picker)
		else
			vim.cmd("wincmd " .. direction)
		end
	else
		vim.cmd("wincmd " .. direction)
	end
end

vim.keymap.set({ "n", "i" }, "<C-l>", function()
	setFocusInsideSnacksPickerOrDefault("l")
end)
vim.keymap.set({ "n", "i" }, "<C-h>", function()
	setFocusInsideSnacksPickerOrDefault("h")
end)
