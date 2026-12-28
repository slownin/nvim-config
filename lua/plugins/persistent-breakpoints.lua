return {
  "Weissle/persistent-breakpoints.nvim",
  dependencies = { "mfussenegger/nvim-dap" },
  event = "BufReadPost", -- ファイル読み込み時に保存済みブレークポイントを復元
  opts = {
    -- 保存先のディレクトリ（デフォルト: vim.fn.stdpath("data") .. "/nvim_checkpoints"）
    save_dir = vim.fn.stdpath("data") .. "/nvim_checkpoints",
    -- ブレークポイントを自動復元するタイミング
    load_breakpoints_event = { "BufReadPost" },
  },
  keys = {
    {
      "<leader>db",
      function()
        require("persistent-breakpoints.api").toggle_breakpoint()
      end,
      desc = "Toggle Breakpoint (Persistent)",
    },
    {
      "<leader>dB",
      function()
        require("persistent-breakpoints.api").set_conditional_breakpoint()
      end,
      desc = "Set Conditional Breakpoint (Persistent)",
    },
    {
      "<leader>dC",
      function()
        require("persistent-breakpoints.api").clear_all_breakpoints()
      end,
      desc = "Clear All Breakpoints (Persistent)",
    },
  },
}
