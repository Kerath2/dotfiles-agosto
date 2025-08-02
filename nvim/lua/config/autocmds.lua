-- Turn off paste mode when leaving insert
vim.api.nvim_create_autocmd("InsertLeave", {
	pattern = "*",
	command = "set nopaste",
})

-- Disable the concealing in some file formats
-- The default conceallevel is 3 in LazyVim
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "json", "jsonc", "markdown" },
	callback = function()
		vim.opt.conceallevel = 0
	end,
})

-- Force transparency for various UI elements
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		-- Make various UI elements transparent
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopePromptBorder", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "NeoTreeEndOfBuffer", { bg = "NONE" })
	end,
})
