return {
  "rcarriga/nvim-dap-ui",
  dependencies = {
    "mfussenegger/nvim-dap",
    "nvim-neotest/nvim-nio",
    {
      "theHamsta/nvim-dap-virtual-text",
      opts = {},
    },
  },
  keys = {
    { "<F5>", function() require("dap").continue() end, desc = "DAP: 開始 / 続行" },
    { "<F10>", function() require("dap").step_over() end, desc = "DAP: ステップオーバー" },
    { "<F11>", function() require("dap").step_into() end, desc = "DAP: ステップイン" },
    { "<F12>", function() require("dap").step_out() end, desc = "DAP: ステップアウト" },
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "DAP: ブレークポイント切替" },
    { "<Leader>dB",
      function()
        require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: '))
      end,
      desc = "DAP: 条件付きブレークポイント",
    },
    {
      "<leader>du",
      function()
        pcall(function() vim.cmd("Neotree close") end)
        require("dapui").toggle()
      end,
      desc = "DAP: UI切替",
    },
  },
  config = function(_, opts)
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup(opts)

    -- デバッグ開始時：neo-treeを閉じてからdapuiを開く
    local function open_dapui()
      pcall(function() vim.cmd("Neotree close") end)
      dapui.open()
    end

    -- デバッグ終了時：dapuiを閉じる
    local function close_dapui()
      dapui.close()
      -- 終了後にneo-treeを自動で再表示したい場合は下の1行のコメントを外してください
      pcall(function() vim.cmd("Neotree show") end)
    end

    dap.listeners.before.attach.dapui_config = open_dapui
    dap.listeners.before.launch.dapui_config = open_dapui
    dap.listeners.before.event_terminated.dapui_config = close_dapui
    dap.listeners.before.event_exited.dapui_config = close_dapui
  end,
}
