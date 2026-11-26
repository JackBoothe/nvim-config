return {
  "saghen/blink.cmp",
  version = "1.*",   -- stable release; downloads a prebuilt binary, so no Rust needed
  dependencies = { "rafamadriz/friendly-snippets" },  -- ready-made snippets for many languages
  event = "InsertEnter",  -- load the first time you enter insert mode
  opts = {
    keymap = { preset = "super-tab" },
    appearance = { nerd_font_variant = "mono" },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 300 },
    },
    signature = { enabled = true },  -- show function parameters as you type
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
}
