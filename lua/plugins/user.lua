
-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

---@type LazySpec
return {
  {
    "akinsho/toggleterm.nvim",
    -- 'keys' — это триггеры. Как только ты нажмешь Space+t+1, 
    -- Lazy загрузит плагин и выполнит команду.
    keys = {
      { "<Leader>t1", "<cmd>1ToggleTerm direction=horizontal<cr>", desc = "Terminal 1" },
      { "<Leader>t2", "<cmd>2ToggleTerm direction=horizontal<cr>", desc = "Terminal 2" },
    },
    opts = {
      direction = "horizontal",
      open_mapping = [[<c-\>]],
      -- Эта функция сработает ПРИ ОТКРЫТИИ терминала
      on_open = function(term)
        vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<esc>", [[<C-\><C-n>]], { noremap = true })
      end,
    },
  },
} 
