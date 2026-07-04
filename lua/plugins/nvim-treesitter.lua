return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	init = function() 
		-- Enable highlights
		vim.api.nvim_create_autocmd("Filetype", {
			pattern = { "<filetype>" },
			callback = function()
				vim.treesitter.start()
			end
		})

		-- Enable folds
		vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
		vim.wo[0][0].foldmethod = "expr"

		-- Enable indentation
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
	config = function()
		require("nvim-treesitter").setup()
		require("nvim-treesitter").install {
			"lua",
			"bash",
			"yaml"
		}
	end
}
