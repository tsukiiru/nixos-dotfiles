return {
  "evergardentheme/nvim",
	lazy = false,
	priority = 1000,
	opts = {},

	config = function()
		require"evergarden".setup({
      theme = { variant="winter", accent="pink" },
      editor = { transparent_background=false, override_terminal=true }
		})
		vim.cmd.colorscheme"evergarden"
	end,
}
