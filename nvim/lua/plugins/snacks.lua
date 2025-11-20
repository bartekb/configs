return {
  "folke/snacks.nvim",
  keys = {
    {
      "<leader>ff",
      function()
        Snacks.picker.pick("files", {
          hidden = true,
          ignored = true,
          exclude = { ".git", "node_modules" },
        })
      end,
      desc = "Find Files (Root Dir)",
    },
    {
      "<leader><space>",
      function()
        Snacks.picker.pick("files", {
          hidden = true,
          ignored = true,
          exclude = { ".git", "node_modules" },
        })
      end,
      desc = "Find Files (Root Dir)",
    },
  },
}
