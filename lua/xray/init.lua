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

local env=os.getenv("HOME")
local f=io.open(env .. "/.local/share/nvim/keybinds.json", "r")
if (f == nil) then
  require("xray.easy_remap").save_datas()
else
  require("xray.easy_keybind_change")
end
require("xray.remap")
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
vim.keymap.set({ "n", "i" }, "<C-LeftMouse>", function()
  local mouse = vim.fn.getmousepos()
  if mouse.winid ~= 0 then
    vim.api.nvim_set_current_win(mouse.winid)
    vim.api.nvim_win_set_cursor(mouse.winid, { mouse.line, math.max(0, mouse.column - 1) })
    vim.lsp.buf.definition()
  end
end, { silent = true, desc = "Go to definition on Ctrl+Click" })

-- Optionnel : désactiver <C-LeftMouse> par défaut en mode insert si besoin
vim.keymap.set("i", "<C-LeftMouse>", "<Cmd>normal! <C-o><CR>", { silent = true })
