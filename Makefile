.PHONY: keymaps

keymaps:
	env NVIM_APPNAME=nvim-dev nvim --headless -u NONE -i NONE -n -l scripts/generate_keymaps.lua
