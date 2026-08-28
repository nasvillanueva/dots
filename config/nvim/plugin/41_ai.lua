local setup_deferred = _G.nxs.deferred_packadd({
  _G.nxs.gh("sudo-tee/opencode.nvim"),
  _G.nxs.gh("noisesfromspace/touchup.nvim"),
})

setup_deferred(function()
  require("opencode").setup({
    preferred_picker = "snacks.nvim",
    preferred_completion = "blink",
  })

  -- ==================================================================== render-markdown
  require("touchup").setup({
    file_types = { "markdown", "opencode_output" },
  })
end)
