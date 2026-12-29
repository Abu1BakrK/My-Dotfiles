return {
  {
    "folke/snacks.nvim",
    opts = {
      image = { enabled = true },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "latex" } },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = { latex = { enabled = false } },
  },
}
