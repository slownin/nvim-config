return {
  "mfussenegger/nvim-dap-python",
  ft = "python",
  dependencies = {
    "mfussenegger/nvim-dap",
    "rcarriga/nvim-dap-ui",
  },
  config = function()
    require("dap-python").setup(vim.fn.expand("~/.venvs/debugpy/bin/python"))
  end,
}
