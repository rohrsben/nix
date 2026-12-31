local dap = require('dap')

-- adapters
-- rust
dap.adapters.lldb = {
    type = 'executable',
    command = vim.env.LLDB_EXE_PATH,
    name = 'lldb'
}

local mi = require('mini.input')
local function get_args(config)
    config = vim.deepcopy(config)
    config.args = function()
        local new_args = vim.fn.expand(
            mi.get({prompt = 'Args: ', scope = 'buffer', handlers = { view = mi.gen_view.floatwin({ style = 'MM' })}})
        )
        if config.type and config.type == "java" then
            return new_args
        end
        return require("dap.utils").splitstr(new_args)
    end
    return config
end


-- keybinds
local function map(mode, lhs, rhs, opts)
    local options = { silent = true }
    if opts then
        options = vim.tbl_extend('force', options, opts)
    end
    vim.keymap.set(mode, lhs, rhs, options)
end

map('n', '<leader>da', function() require("dap").continue({ before = get_args }) end, { desc = "Run with Args" })
map('n', '<leader>db', dap.toggle_breakpoint, { desc = "Debug: Toggle breakpoint" })
map('n', '<leader>do', dap.step_over, { desc = "Debug: Step over" })
map('n', '<leader>di', dap.step_into, { desc = "Debug: Step into" })
map('n', '<leader>dO', dap.step_out, { desc = "Debug: Step out" })
map('n', '<leader>dc', dap.continue, { desc = "Debug: Continue" })
