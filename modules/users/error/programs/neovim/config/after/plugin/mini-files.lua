require('mini.files').setup {
    mappings = {
        close = '<Esc>',
        go_in_plus = 'l',
        go_in = '',
        go_out_plus = '',
    }
}

vim.keymap.set('n', '<leader>e', function() MiniFiles.open() end, {silent = true})

-- Preferred open-in-split keybinds
local split_map = function (buf_id, lhs, direction)
    local rhs = function ()
        local cur_target = MiniFiles.get_explorer_state().target_window
        local new_target = vim.api.nvim_win_call(cur_target, function ()
            vim.cmd(direction .. ' split')
            return vim.api.nvim_get_current_win()
        end)

        MiniFiles.set_target_window(new_target)
        MiniFiles.go_in()
        MiniFiles.close()
    end

    vim.keymap.set('n', lhs, rhs, {buffer = buf_id})
end

vim.api.nvim_create_autocmd('User', {
    pattern = 'MiniFilesBufferCreate',
    callback = function (args)
        local buf_id = args.data.buf_id
        split_map(buf_id, '<C-x>', 'belowright horizontal')
        split_map(buf_id, '<C-v>', 'belowright vertical')
    end
})

-- Show/hide hidden files keybind
local show_hidden = false
local filter_show = function(fs_entry) return true end
local filter_hide = function(fs_entry)
    return not vim.startswith(fs_entry.name, '.')
end

local toggle_dotfiles = function()
    show_hidden = not show_hidden
    local new_filter = show_hidden and filter_show or filter_hide
    MiniFiles.refresh({ content = { filter = new_filter } })
end

vim.api.nvim_create_autocmd('User', {
    pattern = 'MiniFilesBufferCreate',
    callback = function(args)
        local buf_id = args.data.buf_id
        vim.keymap.set('n', 'H', toggle_dotfiles, { buffer = buf_id })
    end,
})
