vim.keymap.set('n', '<leader>dd', '<cmd>DapViewToggle<cr>')

vim.api.nvim_create_autocmd("WinResized", {
    callback = function()
        local win = require("dap-view.state").winnr

        if not win then
            return
        end

        local cfg = require("dap-view.setup").config

        local pos_ = cfg.windows.position
        local pos = type(pos_) == "function" and pos_() or pos_

        vim.g._dv_size = pos == "below" and vim.api.nvim_win_get_height(win) or vim.api.nvim_win_get_width(win)
    end,
})

require('dap-view').setup {
    windows = {
        size = function ()
            return vim.g._dv_size or 0.4
        end
    }
}
