return {
  -- 1. El extra dap.core (que ahora sobrescribiremos parcialmente)
  { import = "lazyvim.plugins.extras.dap.core" },
  -- 2. El extra lang.python
  { import = "lazyvim.plugins.extras.lang.python" },
  -- 3. Tu configuración para nvim-dap-python (la que ya tienes)
  {
    "mfussenegger/nvim-dap-python",
    config = function()
      local debugpy_path = require("mason-registry").get_package("debugpy"):get_install_path()
      local python_path = debugpy_path .. "/venv/bin/python"
      if vim.loop.os_uname().sysname:find("Windows") then
        python_path = debugpy_path .. "\\venv\\Scripts\\python.exe"
      end
      require("dap-python").setup(python_path)
    end,
  },
  -- 4. La nueva configuración para nvim-dap-ui que evita el cierre
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "nvim-neotest/nvim-nio" },
    config = function(_, opts)
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup(opts)
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open({})
      end
      -- Los listeners de cierre se omiten deliberadamente.
    end,
  },
}
