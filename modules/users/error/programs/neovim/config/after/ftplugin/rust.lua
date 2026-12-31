vim.api.nvim_set_hl(0, '@lsp.type.parameter', {
    underline = true
})

vim.keymap.set('n', '<leader>D', '<cmd>RustLsp debuggables<cr>', { desc = 'Open Rustaceanvim debug list' })
