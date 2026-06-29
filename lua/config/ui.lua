------------------------------------------------------------
-- User Interface
------------------------------------------------------------

------------------------------------------------------------
-- Bufferline
------------------------------------------------------------

require("bufferline").setup({
  options = {
    mode = "buffers",

    diagnostics = "nvim_lsp",

    separator_style = "slant",

    always_show_bufferline = true,

    show_buffer_close_icons = true,

    show_close_icon = false,
  },
})

------------------------------------------------------------
-- Highlight Colors
------------------------------------------------------------

require("nvim-highlight-colors").setup({
  render = "background",
  enable_named_colors = true,
  enable_tailwind = true,
})
