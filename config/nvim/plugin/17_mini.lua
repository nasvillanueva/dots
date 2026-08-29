local setup_deferred = _G.nxs.deferred_packadd({
  _G.nxs.gh("nvim-mini/mini.nvim"),
})

setup_deferred(function()
  require("mini.surround").setup()
  require("mini.comment").setup()
  require("mini.pairs").setup()
  require("mini.ai").setup()
  require("mini.move").setup()
  require("mini.statuscolumn").setup({
    content = {
      active = MiniStatuscolumn.gen_content.main({
        format = "fs=l",
      }),
    },
  })
end)
