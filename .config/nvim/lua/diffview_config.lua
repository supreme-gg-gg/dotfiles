return {
  "sindrets/diffview.nvim",
  main = "diffview",
  cmd = {
    "DiffviewOpen",
    "DiffviewClose",
    "DiffviewToggleFiles",
    "DiffviewFocusFiles",
    "DiffviewRefresh",
    "DiffviewFileHistory",
  },
  dependencies = {
    "nvim-tree/nvim-web-devicons", -- Optional: for file icons
  },
  opts = {}, -- Runs require("diffview").setup(opts)
}
