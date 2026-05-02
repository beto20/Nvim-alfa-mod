return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("gruvbox").setup({
        contrast = "medium",
        transparent_mode = false, -- MUST be false
      })

      vim.opt.background = "dark"
      vim.cmd("colorscheme gruvbox")

      -- 🔥 FORCE background (this is the key fix)
      vim.api.nvim_set_hl(0, "Normal", { bg = "#282828" })
      vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#282828" })
    end,
  },
}
