return {
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false,
		build = ':TSUpdate',
		config = function()
			require('nvim-treesitter').setup({
				ensure_installed = { "c", "lua", "python", "css", "cpp", "javascript", "html" },
			})

			vim.api.nvim_create_autocmd('FileType', {
				pattern = { "c", "lua", "python", "css", "cpp", "javascript", "html" },
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	}
}
