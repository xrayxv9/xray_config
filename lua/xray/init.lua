local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- downloads lazyvim if it doesn't exists

if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

require("xray.remap")
-- require("xray.easy_remap").save_datas()
require("xray.easy_keybind_change")
require("xray.set")
require("lazy").setup({
    { import = "plugins" },
    { import = "plugins.themes" },
}, {
    change_detection = {
        notify = false,
    },
})
require("xray.theme_picker")
require("xray.help_page")


vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Shows what has been copied when doing yy',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.o.clipboard = "unnamedplus"
vim.o.updatetime = 400


vim.diagnostic.config({
	virtual_text = false,  -- ne pas afficher inline
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		focusable = true,
		show_header = true,
		source = "always",
		border = "rounded",
	},
	signs = {
		text ={
			  [vim.diagnostic.severity.ERROR] = "🔴",
			  [vim.diagnostic.severity.WARN]  = "🟠",
			  [vim.diagnostic.severity.INFO]  = "🔵",
			  [vim.diagnostic.severity.HINT]  = "🟢",
		},
	},
})

-- Affiche le popup d'erreur LSP quand le curseur reste sur une ligne avec erreur
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false })
  end
})

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)
