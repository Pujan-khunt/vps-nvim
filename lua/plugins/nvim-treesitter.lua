return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	init = function() 
		vim.api.nvim_create_autocmd("Filetype", {
			pattern = { "<filetype>" },
			callback = function()
        -- Enable highlights
				vim.treesitter.start()

        -- Enable folds
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.wo[0][0].foldmethod = "expr"

        -- Enable indentation
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		})
	end,
	config = function()
		require("nvim-treesitter").setup()
		require("nvim-treesitter").install {
			"lua",
			"bash",
			"yaml",
      "cpp",
		}
	end
}
