return {
    "neovim/nvim-lspconfig",
    config = function()
	vim.lsp.enable("clangd")
	vim.diagnostic.config({ virtual_text = true })

	vim.api.nvim_create_autocmd("LspAttach", {
	    callback = function(ev)
		local opts = { buffer = ev.buf }
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "<leader>ws",
		    require("telescope.builtin").lsp_dynamic_workspace_symbols, opts)
	    end,
	})
    end,
}

