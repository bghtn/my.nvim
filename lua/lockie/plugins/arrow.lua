return {
  'otavioschwanck/arrow.nvim',
  dependencies = {
    { 'echasnovski/mini.icons' },
  },
  opts = {
    show_icons = true,
    leader_key = ';', -- Recommended to be a single key
    buffer_leader_key = 'm', -- Per Buffer Mappings
    -- Key bookmarks by git repo root, not raw cwd, so browsing subdirectories
    -- via oil (which chdir's on every OilEnter) doesn't switch bookmark sets.
    save_key = 'git_root',
  },
}
