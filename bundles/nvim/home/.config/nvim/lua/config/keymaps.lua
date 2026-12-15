local map = vim.keymap.set
-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
if vim.g.vscode then
  -- VSCode extension
  require("config.keymaps_vscode")
else
  -- ordinary Neovim
  map("i", "jj", "<ESC>", { silent = true })
  map("i", "jk", "<cmd>w<cr><ESC>", { silent = true })

  -- OS clipboard
  -- <leader>y is a standalone operator (no child maps) so which-key still
  -- shows the motion/text-object cheatsheet in operator-pending mode.
  -- (<leader>yiw, <leader>yiq, <leader>yi", <leader>ya{, <leader>y$, ...)
  map({ "n", "x" }, "<leader>y", '"+y', { silent = true, desc = "Yank to system clipboard" })
  -- whole line on a non-prefix key, mirroring vim's y/Y
  map("n", "<leader>Y", '"+yy', { silent = true, desc = "Yank line to system clipboard" })
  map({ "n", "v" }, "<leader>P", '"+p', { silent = true, desc = "Paste from system clipboard" })

  -- Copy current file's name/path to system clipboard (under the <leader>f find group)
  local function with_pos(path)
    return path .. ":" .. vim.fn.line(".") .. ":" .. vim.fn.col(".")
  end
  map("n", "<leader>fyy", function() vim.fn.setreg("+", vim.fn.expand("%:t")) end, { desc = "Yank filename" })
  map("n", "<leader>fyl", function() vim.fn.setreg("+", with_pos(vim.fn.expand("%:t"))) end, { desc = "Yank filename + line:col" })
  map("n", "<leader>fYY", function() vim.fn.setreg("+", vim.fn.expand("%:.")) end, { desc = "Yank relative path" })
  map("n", "<leader>fYl", function() vim.fn.setreg("+", with_pos(vim.fn.expand("%:."))) end, { desc = "Yank relative path + line:col" })

  -- Herdr app (GUI): ctrl+h/j/k/l moves between nvim splits, and at the edge
  -- hands off to Herdr (dx-nav.edge, which also works from layout terminal
  -- blocks). Herdr's `dx-nav` mod (herdr-dx) forwards these keys to nvim when it's the
  -- focused program, over this socket (~/.cache/herdr-nvim/<terminal>.sock):
  -- `hc keys` waits for ~3 s of no typing, which made navigation lag.
  -- (The Herdr TUI uses herdr-splits.nvim.)
  if vim.env.HC_TERMINAL_ID and vim.env.HERDR_ENV ~= "1" then
    local dir = vim.fn.expand("~/.cache/herdr-nvim")
    vim.fn.mkdir(dir, "p")
    local sock = dir .. "/" .. vim.env.HC_TERMINAL_ID .. ".sock"
    -- Keep a live one (an outer nvim in the same terminal owns it); clear a dead one.
    local live = vim.uv.fs_stat(sock) and pcall(function() vim.fn.chanclose(vim.fn.sockconnect("pipe", sock)) end)
    if not live then
      os.remove(sock)
      pcall(vim.fn.serverstart, sock)
    end
    for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
      map("n", "<C-" .. key .. ">", function()
        local win = vim.api.nvim_get_current_win()
        vim.cmd("wincmd " .. key)
        if vim.api.nvim_get_current_win() == win then
          vim.system({ "herdr-app", "do", "dx-nav.edge:" .. dir })
        end
      end, { silent = true, desc = "Window/pane " .. dir })
    end
  end
end
