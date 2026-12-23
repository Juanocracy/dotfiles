hl.window_rule({
	match = { class = "zen-browser" },
	workspace = "1 silent",
})

hl.window_rule({
	match = { class = "discord" },
	workspace = "3 silent",
})

hl.window_rule({
	match = { class = "steam" },
	workspace = "3 silent",
})

hl.window_rule({
	match = { class = "^(dev\\.noctalia\\.luciole)$" },
	float = true,
})

hl.window_rule({
	match = { class = "org.pulseaudio.pavucontrol" },
	float = true,
})
