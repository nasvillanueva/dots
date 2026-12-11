vim.cmd("packadd nvim.undotree")
_G.nxs.keybind_set("n", "<leader>U", function()
  require("undotree").open({
    command = "50vnew",
  })
end, "Open undotree")

vim.pack.add({
  {
    src = _G.nxs.gh("evergardentheme/nvim"),
    name = "evergarden",
  },
  _G.nxs.gh("linrongbin16/lsp-progress.nvim"),
  _G.nxs.gh("nvim-lualine/lualine.nvim"),
  _G.nxs.gh("folke/which-key.nvim"),
  _G.nxs.gh("stevearc/oil.nvim"),
  _G.nxs.gh("f-person/auto-dark-mode.nvim"),
})

-- ==================================================================== colorscheme
local function set_evergarden_variant(variant, background)
  vim.opt.background = background
  require("evergarden").setup({
    theme = {
      variant = variant,
      accent = "green",
    },
    editor = {
      transparent_background = false,
    },
  })
  vim.cmd.colorscheme("evergarden")
end

local function get_macos_background()
  local result = vim
    .system({ "defaults", "read", "-g", "AppleInterfaceStyle" }, { text = true })
    :wait()
  return (result.stdout or ""):match("Dark") and "dark" or "light"
end

local initial_background = get_macos_background() or vim.o.background
local initial_variant = initial_background == "dark" and "winter" or "spring"
set_evergarden_variant(initial_variant, "dark")

require("auto-dark-mode").setup({
  fallback = initial_background,
  set_dark_mode = function()
    set_evergarden_variant("winter", "dark")
  end,
  set_light_mode = function()
    set_evergarden_variant("spring", "dark")
  end,
})

-- ==================================================================== lsp progress
local lspProgress = require("lsp-progress")
lspProgress.setup({
  client_format = function(client_name, spinner)
    return {
      name = client_name,
      body = spinner,
    }
  end,
  format = function(client_messages)
    local active_clients = {}
    for _, msg in ipairs(client_messages) do
      active_clients[msg.name] = msg.body
    end

    local all_clients = vim.lsp.get_clients()
    if #all_clients == 0 then
      return ""
    end

    table.sort(all_clients, function(a, b)
      return a.name < b.name
    end)

    local builder = {}
    for _, client in ipairs(all_clients) do
      local spinner = active_clients[client.name]
      if spinner and spinner ~= "" then
        table.insert(builder, string.format("%s %s", client.name, spinner))
      else
        table.insert(builder, client.name)
      end
    end

    local sign = "" -- nf-fa-gear
    return sign .. " " .. table.concat(builder, ", ")
  end,
})

-- ==================================================================== lualine
local lualine = require("lualine")
lualine.setup({
  sections = {
    lualine_c = {
      {
        "filename",
        path = 3,
      },
    },
    lualine_x = {
      function()
        return lspProgress.progress()
      end,
      "filetype",
    },
  },
})

_G.nxs.new_autocmd("User", "LspProgressStatusUpdated", lualine.refresh)

-- ==================================================================== whickey
local wk = require("which-key")
vim.opt.timeout = true
vim.opt.timeoutlen = 300

wk.setup({
  preset = "helix",
  show_help = false,
})

wk.add({
  {
    mode = { "n", "v" },
    { "<leader><tab>", group = "tab" },
    { "<leader>c", group = "code" },
    { "<leader>f", group = "files" },
    { "<leader>g", group = "git" },
    { "<leader>gh", group = "hunks" },
    { "<leader>l", group = "lsp" },
    { "<leader>s", group = "search" },
    { "<leader>v", group = "nvim" },
    { "<leader>x", group = "quickfix/loclist" },
    { "[", group = "prev" },
    { "]", group = "next" },
    { "g", group = "goto" },
  },
})

-- ==================================================================== oil
require("oil").setup({
  view_options = {
    show_hidden = true,
  },
  skip_confirm_for_simple_edits = true,
  lsp_file_methods = {
    enabled = true,
    autosave_changes = true,
  },
  keymaps = {
    ["<C-l>"] = false,
  },
})

_G.nxs.keybind_set("n", "<leader>e", "<CMD>Oil<CR>", "File Explorer")

local setup_deferred = _G.nxs.deferred_packadd({
  _G.nxs.gh("folke/todo-comments.nvim"),
})

setup_deferred(function()
  -- NOOP
end)
