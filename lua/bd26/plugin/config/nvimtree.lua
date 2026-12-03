dofile(vim.g.base2_cache .. "nvimtree")

return {
	filters = { dotfiles = false },
	disable_netrw = true,
	hijack_cursor = true,
	sync_root_with_cwd = true,
	update_focused_file = {
		enable = true,
		update_root = false,
	},
	view = {
		width = 20,
		preserve_window_proportions = true,
	},
	renderer = {
		root_folder_label = ":~:s?$?/..?",
		highlight_git = true,
		indent_markers = { enable = true },
		icons = {
			glyphs = {
				default = "󰈚",
				git = { unmerged = "" },
			},
		},
	},
}
