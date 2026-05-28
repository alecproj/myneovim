.PHONY: keymaps

keymaps:
	nvim --headless -u init.lua +'luafile scripts/generate_keymaps.lua' +qa
