require("lazy").setup({
    { import = "plugins.lsp" },
    { import = "plugins.ui" },
    { import = "plugins.editor" },
    { import = "plugins.tools" },
    { import = "plugins.completion" },
    { import = "plugins.lang" },
    { import = "plugins.jupyter" },
}, {
    rocks = { enabled = false }, -- image.nvimはmagick_cli（システムのImageMagick CLI）を使うためluarocksは不要
})
