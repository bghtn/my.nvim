return {
  'stevearc/oil.nvim',
  keys = {
    { '-', '<cmd>Oil<cr>', desc = 'Open file explorer' },
  },
  opts = {
    default_file_explorer = true,
    watch_for_changes = true,
    view_options = {
      show_hidden = true,
    },
  },
  dependencies = { 'echasnovski/mini.icons' },
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
}
