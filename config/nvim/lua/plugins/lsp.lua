return {
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},

	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim" },
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {},
			})
		end,
	},

	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "saghen/blink.cmp" },

		vim.lsp.config("*", {
			capabilities = vim.tbl_deep_extend(
				"force",
				vim.lsp.protocol.make_client_capabilities(),
				require("blink.cmp").get_lsp_capabilities(null, true),
				{
					textDocument = {
						semanticTokens = {
							multilineTokenSupport = true,
						},
					},
				}
			),
		}),

		vim.lsp.config("clangd", {
			filetypes = {
				"c",
				"cpp",
			},
			cmd = {
				"clangd",
				"--background-index",
				"--clang-tidy",
				"--header-insertion=iwyu",
				"--completion-style=detailed",
				"--function-arg-placeholders=1",
				"--fallback-style=llvm",
				"--log=error",
			},
		}),

		vim.lsp.config("rust_analyzer", {
			settings = {
				["rust-analyzer"] = {
					imports = {
						granularity = {
							group = "module",
						},
						prefix = "self",
					},
					cargo = {
						buildScripts = {
							enable = true,
						},
					},
					procMacro = {
						enable = true,
					},
				},
			},
		}),

		config = function()
			if not vim.lsp.is_enabled("clangd") then
				vim.lsp.enable("clangd", clangd_opts)
			end
			if not vim.lsp.is_enabled("rust_analyzer") then
				vim.lsp.enable("rust_analyzer")
			end
		end,
	},

	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPost", "BufWritePost", "BufNewFile" },
		opts = {},
	},
}
