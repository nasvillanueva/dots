local setup_deferred = _G.nxs.deferred_packadd({
  _G.nxs.gh("sudo-tee/opencode.nvim"),
  _G.nxs.gh("MeanderingProgrammer/render-markdown.nvim"),
})

setup_deferred(function()
  require("opencode").setup({
    preferred_picker = "snacks.nvim",
    preferred_completion = "blink",
  })

  -- ==================================================================== render-markdown
  require("render-markdown").setup({
    anti_conceal = { enabled = false },
    file_types = { "opencode_output", "markdown" },
  })
end)
