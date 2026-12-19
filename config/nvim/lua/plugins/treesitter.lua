return {
    'nvim-treesitter/nvim-treesitter',
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
	require("nvim-treesitter").install({ "cpp", "c", "nix", "meson", "lua", "vimdoc" })
	vim.api.nvim_create_autocmd('FileType', {
	    pattern = { "cpp", "c", "nix", "meson", "lua" },
	    callback = function() vim.treesitter.start() end,
	})
    end,
}
