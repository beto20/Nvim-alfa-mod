return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },

    opts = {
      ensure_installed = {
        "go",
        "gomod",
        "gosum",
        "gowork",
        "lua",
        "json",
        "yaml",
        "dockerfile",
        "bash",
        "markdown",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },

    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
}
