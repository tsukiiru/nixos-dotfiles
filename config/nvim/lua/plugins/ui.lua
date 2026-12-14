return {
	--- animations
	{ "sphamba/smear-cursor.nvim", opts = {
		cursor_color = "none",
		hide_target_hack = true,
	} },

	-- dashboard
	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			local function load_ascii_art(filepath)
				local file = io.open(filepath, "r")

				local lines = {}

				if file then
					for line in file:lines() do
						table.insert(lines, line)
					end
					file:close()
				end

				table.insert(lines, 1, "")
				table.insert(lines, "")

				return lines
			end

			require("dashboard").setup({
				config = {
					header = load_ascii_art(vim.fn.stdpath("config") .. "/ascii.txt"),
					project = {
						label = "recent projects:",
					},
					mru = {
						label = "recent files:",
					},
					shortcut = {
						{ icon = "󰒲 ", desc = "lazy", group = "shortcut_1", action = "Lazy", key = "l" },
						{
							icon = "󰍉 ",
							desc = "files",
							group = "shortcut_2",
							action = "Telescope find_files",
							key = "f",
						},
						{ icon = "  ", desc = "mason", group = "shortcut_4", action = "Mason", key = "m" },
						{ icon = "󰠜 ", desc = "quit", group = "shortcut_3", action = "qa", key = "q" },
					},
					footer = {
						"",
						"   don't forget to stay hydrated! :3",
					},
				},
			})

			vim.api.nvim_set_hl(0, "DashboardHeader", { link = "Green" })
			vim.api.nvim_set_hl(0, "DashboardFooter", { link = "Green" })
			vim.api.nvim_set_hl(0, "shortcut_1", { fg = "#9ccfd8" })
			vim.api.nvim_set_hl(0, "shortcut_2", { fg = "#ebbcba" })
			vim.api.nvim_set_hl(0, "shortcut_3", { fg = "#eb6f92" })
			vim.api.nvim_set_hl(0, "shortcut_4", { fg = "#c4a7e7" })
		end,
	},

	-- cool looking bar
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			local function folder()
				local full_dir = vim.fn.execute("pwd"):gsub("%z", "") -- also strip the null byte
				local dir = full_dir:match("([^/]+)$") -- only get the folder name
				return dir
			end

			local function arrow()
				return ""
			end

			local function left_separator()
				return ""
			end

			local function right_separator()
				return ""
			end

			require("lualine").setup({
				options = {
					theme = "auto",
					icons_enabled = true,
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },
					globalstatus = true,
					hide = {
						statusline = false,
					},
				},
				extensions = {
					"nvim-tree",
					"trouble",
					"lazy",
				},
				sections = {
					lualine_a = {
						{
							"mode",
							fmt = function(str)
								return str:lower()
							end,
							--[[
							separator = {
								left = left_separator(),
								right = right_separator(),
							},
              ]]
						},
					},
					lualine_b = {
						{
							"branch",
							--  separator = { right = right_separator() }
						},
					},
					lualine_c = {
						{
							folder,
							separator = {
								left = "",
								right = "",
							},
							padding = {
								left = 1,
								right = 1,
							},
						},
						{
							arrow,
							separator = {
								left = "",
								right = "",
							},
							padding = {
								left = 0,
								right = 1,
							},
						},
						{
							"filetype",
							icon_only = true,
							separator = { left = "", right = "" },
							padding = {
								left = 1,
								right = 0,
							},
						},
						{
							"filename",
							separator = {
								left = "",
								right = "",
							},
							padding = 0,
						},
					},
					lualine_x = { "" },
					lualine_y = { "" },
					lualine_z = { "" },
				},
			})

			local highlights =
				{ "StatusLine", "StatusLineNC", "TabLine", "TabLineFill", "TabLineSel", "WinBar", "WinBarNC" }
			for _, hl in pairs(highlights) do
				vim.api.nvim_set_hl(0, hl, { bg = "none" })
			end
		end,
	},

	{
		"j-hui/fidget.nvim",
		opts = {},
	},

	-- nvimtree
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },

		config = function()
			require("nvim-tree").setup()

			vim.keymap.set("n", "<leader> e", ":NvimTreeToggle <CR>")

			vim.api.nvim_set_hl(0, "NvimTreeFolderName", { bold = true })
			vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", { bold = true })
		end,
	},

	{
		"nvim-mini/mini.icons",
		lazy = true,
		opts = {
			file = {
				[".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" },
				["devcontainer.json"] = { glyph = "", hl = "MiniIconsAzure" },
			},
			filetype = {
				dotenv = { glyph = "", hl = "MiniIconsYellow" },
			},
		},
		init = function()
			package.preload["nvim-web-devicons"] = function()
				require("mini.icons").mock_nvim_web_devicons()
				return package.loaded["nvim-web-devicons"]
			end
		end,
	},

	{
		"nvim-mini/mini.indentscope",
		event = { "BufReadPost", "BufWritePost", "BufNewFile" },
		version = false, -- wait till new 0.7.0 release to put it back on semver
		opts = {
			-- symbol = "▏",
			symbol = "│",
			options = { try_as_border = true },
		},
		init = function()
			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"Trouble",
					"alpha",
					"dashboard",
					"fzf",
					"help",
					"lazy",
					"mason",
					"neo-tree",
					"notify",
					"sidekick_terminal",
					"toggleterm",
					"trouble",
				},
				callback = function()
					vim.b.miniindentscope_disable = true
				end,
			})
		end,
	},

	{
		"lukas-reineke/indent-blankline.nvim",
		event = { "BufReadPost", "BufWritePost", "BufNewFile" },
		opts = function()
			return {
				indent = {
					char = "│",
					tab_char = "│",
				},
				scope = { show_start = false, show_end = false, enabled = false },
				exclude = {
					filetypes = {
						"Trouble",
						"alpha",
						"dashboard",
						"help",
						"lazy",
						"mason",
						"neo-tree",
						"notify",
						"toggleterm",
						"trouble",
					},
				},
			}
		end,
		main = "ibl",
	},

	{
		"nvim-mini/mini.animate",
		event = "VeryLazy",
		config = function()
			require("mini.animate").setup()
		end,
	},
}
