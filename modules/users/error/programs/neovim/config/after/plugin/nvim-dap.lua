local dap = require('dap')

-- adapters
-- rust
dap.adapters.lldb = {
    type = 'executable',
    command = vim.env.LLDB_EXE_PATH,
    name = 'lldb'
}

-- keybinds
local function map(mode, lhs, rhs, opts)
    local options = { silent = true }
    if opts then
        options = vim.tbl_extend('force', options, opts)
    end
    vim.keymap.set(mode, lhs, rhs, options)
end

map('n', '<leader>db', dap.toggle_breakpoint, { desc = "Debug: Toggle breakpoint" })
map('n', '<leader>do', dap.step_over, { desc = "Debug: Step over" })
map('n', '<leader>di', dap.step_into, { desc = "Debug: Step into" })
map('n', '<leader>dO', dap.step_out, { desc = "Debug: Step out" })
map('n', '<leader>dc', dap.continue, { desc = "Debug: Continue" })
