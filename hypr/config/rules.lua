--Move workspaces
hl.window_rule({
	name = "steam-move",
	match = {
		class = "steam",
	},
	workspace = "special:steam",
})
hl.window_rule({
	name = "music-move",
	match = {
		class = "Spotify",
	},
	workspace = "special:music",
})
hl.window_rule({
	name = "discord-move",
	match = {
		class = "discord",
	},
	workspace = "special:discord",
})
hl.window_rule({
	name = "shell-move",
	match = { class = "floating-terminal" },
	float = true,
	center = true,
	size = { 1000, 600 },
})
--Toggle opacity
hl.window_rule({ match = { tag = "opacity1" }, opacity = "1.0 override" })
-- hide notifications
hl.layer_rule({
	match = { namespace = "notifications" },
	animation = "slide",
	no_screen_share = true,
})
