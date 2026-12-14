return {
  "romgrk/barbar.nvim",
    dependencies = {
      'lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
      'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
    },
    init = function() vim.g.barbar_auto_setup = false end,
  config = function()
    require("barbar").setup({
            animation = true,
            auto_hide = 1,
              highlight_visible = true,

            icons = {
                preset = "slanted",

            }
        })

    vim.api.nvim_set_keymap("n", _G.keybinds.buffer_file.move_right, "<Cmd>BufferNext<CR>", { noremap = true, silent = true })
    vim.api.nvim_set_keymap("n", _G.keybinds.buffer_file.move_left, "<Cmd>BufferPrevious<CR>", { noremap = true, silent = true })
    vim.api.nvim_set_keymap("n", _G.keybinds.buffer_file.close, "<Cmd>BufferClose<CR>", { noremap = true, silent = true })
  end,
}
