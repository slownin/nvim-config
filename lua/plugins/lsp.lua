return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
  },
  config = function()
    -- mason-lspconfigのセットアップ前に、lspconfigを確実にロードさせておく
    require("lspconfig")

    -- 外部設定を事前読み込み
    local lua_ls_custom = require("lsp.lua_ls")
    vim.lsp.config("lua_ls", lua_ls_custom)

    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "pyright",
        "ts_ls",
      },
      automatic_enable = true,
    })

    -- 診断の見た目設定
    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      update_in_insert = false,
    })
  end,
}
