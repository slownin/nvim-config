return {
  "TheLeoP/powershell.nvim",
  ft = "ps1",
  dependencies = {
    "mason-org/mason.nvim",
    "mfussenegger/nvim-dap",
  },
  opts = function()
    local opts = {
      bundle_path = vim.fn.stdpath("data") .. "/mason/packages/powershell-editor-services",
    }

    if vim.fn.has("win32") == 1 then
      opts = vim.tbl_deep_extend("force", opts, {
        shell = "powershell.exe",
      })
    end

    return opts
  end,
  config = function(_, opts)
    local registry = require("mason-registry")
    if not registry.is_installed("powershell-editor-services") then
      vim.cmd("MasonInstall powershell-editor-services")
    end

    require("powershell").setup(opts)

    -- デバッグ開始・終了時のターミナル自動開閉（PowerShell固有設定）
    local dap = require("dap")

    local function toggle_ps_term(session)
      if session and session.config and session.config.type == "ps1" then
        pcall(function()
          require("powershell").toggle_debug_term()
        end)
      end
    end

    -- dapui.open()（before.launch / before.attach）の後に開くため after.event_initialized を使用
    dap.listeners.after.event_initialized["ps1_debug_term"] = toggle_ps_term
    dap.listeners.before.event_terminated["ps1_debug_term"] = toggle_ps_term
    dap.listeners.before.event_exited["ps1_debug_term"] = toggle_ps_term
  end,
}
