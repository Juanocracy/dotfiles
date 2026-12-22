-- Your keybinds. dms setup never overwrites this file.
-- Loaded after binds.lua: binding a stock key here replaces it, hl.unbind("SUPER + X") frees it.
-- Saving in the DMS keybind editor rewrites this file and keeps only hl.bind/hl.unbind lines.

hl.unbind("XF86AudioNext")
hl.bind("XF86AudioNext", hl.dsp.global("com.github.th-ch.youtube-music:180C40D261DD795575869E6CFD957297-MediaNextTrack"), { description = "com.github.th-ch.youtube-music shortcut: MediaNextTrack" })
hl.unbind("XF86AudioPlay")
hl.bind("XF86AudioPlay", hl.dsp.global("com.github.th-ch.youtube-music:AE2FAC4AD56A3AC80E13292518BDF666-MediaPlayPause"), { description = "com.github.th-ch.youtube-music shortcut: MediaPlayPause" })
hl.unbind("XF86AudioPrev")
hl.bind("XF86AudioPrev", hl.dsp.global("com.github.th-ch.youtube-music:E605C05489835A532060E3AE190BB369-MediaPrevTrack"), { description = "com.github.th-ch.youtube-music shortcut: MediaPrevTrack" })
