return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      dashboard = { enabled = false },
      indent = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      terminal = { enabled = true },
    },
  },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {
      terminal_cmd = vim.fn.expand("~/.local/bin/claude"),
    },
    keys = {
      { "<leader>a", nil, desc = "AI" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Claude: toggle" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Claude: focus" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Claude: resume" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Claude: continue" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Claude: select model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Claude: add buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Claude: send selection" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Claude: add file",
        ft = { "oil", "netrw" },
      },
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Claude: accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Claude: deny diff" },
    },
  },
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>ao",
        function()
          Snacks.terminal.open({ "codex" }, { win = { position = "right", width = 0.40 } })
        end,
        desc = "Codex: open",
      },
      {
        "<leader>aO",
        function()
          Snacks.terminal.toggle({ "codex" }, { win = { position = "right", width = 0.40 } })
        end,
        desc = "Codex: toggle",
      },
      {
        "<leader>aB",
        function()
          local file = vim.fn.expand("%:p")
          if file == "" then
            vim.notify("No current file", vim.log.levels.WARN)
            return
          end
          vim.fn.setreg("+", "@" .. file)
          vim.notify("Copied Codex file reference")
        end,
        desc = "Codex: copy buffer ref",
      },
      {
        "<leader>ap",
        function()
          local file = vim.fn.expand("%:p")
          if file == "" then
            vim.notify("No current file", vim.log.levels.WARN)
            return
          end
          local start_line = vim.fn.line("v")
          local end_line = vim.fn.line(".")
          if start_line > end_line then
            start_line, end_line = end_line, start_line
          end
          vim.fn.setreg("+", string.format("@%s#L%d-L%d", file, start_line, end_line))
          vim.notify("Copied Codex selection reference")
        end,
        mode = "v",
        desc = "Codex: copy selection ref",
      },
    },
  },
}
