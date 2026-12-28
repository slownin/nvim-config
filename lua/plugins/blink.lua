return {
  "saghen/blink.cmp",
  version = "1.*", -- ビルド済みバイナリ（Rust製マッチャー）を自動取得するため必須
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = {
    "folke/lazydev.nvim", -- Lua API・プラグイン補完連携用
  },
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- キーマップ設定（'default' / 'super-tab' / 'enter' から選択可能）
    keymap = {
      preset = "default",
      -- よく使われる追加調整例（必要に応じて変更）
      ["<C-s>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<CR>"] = { "accept", "fallback" }, -- Enterで候補確定（改行したい時は未選択ならそのまま改行）
      ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
    },

    appearance = {
      nerd_font_variant = "mono",
    },

    completion = {
      -- 補完候補の横にドキュメント（型や説明）を自動表示
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
      },
      -- 最初の候補を自動選択しない場合は auto_select = false に変更
      list = {
        selection = { preselect = true, auto_insert = false },
      },
    },

    -- 補完ソースの定義（lazydev を組み込み）
    sources = {
      default = { "lazydev", "lsp", "path", "snippets", "buffer" },
      providers = {
        lazydev = {
          name = "LazyDev",
          module = "lazydev.integrations.blink",
          score_offset = 100, -- Lua編集時に lazydev の候補を優先表示
        },
      },
    },

    -- 関数の引数ヒント（シグネチャヘルプ）を有効化
    signature = {
      enabled = true,
    },
  },
  opts_extend = { "sources.default" },
}
