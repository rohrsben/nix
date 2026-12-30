local clamp = function (min, max, val)
    val = math.floor(0.8 * val)
    if val <= min then return min end
    if val >= max then return max end
    return val
end

require('mini.pick').setup {
    window = {
        config = function()
            local width = clamp(5, 60, vim.o.columns)
            local height = clamp(5, 40, vim.o.lines)
            return {
                anchor = 'NW', height = height, width = width,
                row = math.floor(0.5 * (vim.o.lines - height)),
                col = math.floor(0.5 * (vim.o.columns - width)),
            }
        end
    },
    mappings = {
        choose_in_split = '<C-x>',
        choose_in_vsplit = '<C-v>',
        scroll_left = '',
        mark = '',
    },
}

local pick = require('mini.pick')
local ns_id = vim.api.nvim_create_namespace('mini_pick_dirs')
local show_dimmed_dir = function(buf_id, items_to_show, query)
    -- render the items
    pick.default_show(buf_id, items_to_show, query, { show_icons = true })

    -- clear any previous highlights
    vim.api.nvim_buf_clear_namespace(buf_id, ns_id, 0, -1)

    -- include icons
    local lines = vim.api.nvim_buf_get_lines(buf_id, 0, -1, false)

    for i, line in ipairs(lines) do
        local last_slash = line:match('^.*()/')
        if last_slash then
            local row = i - 1
            vim.api.nvim_buf_set_extmark(buf_id, ns_id, row, 0, {
                end_row = row,
                end_col = last_slash,
                hl_group = 'Comment',
                hl_mode = 'combine',
                priority = 100,
            })
        end
    end
end

local files_picker = function ()
    local show_hidden = false
    local show_sym = true

    local function get_items()
        local cmd = { 'rg', '--files', '--color=never' }
        if show_hidden then table.insert(cmd, '--hidden') end
        if show_sym then table.insert(cmd, '--follow') end

        local result = vim.fn.systemlist(cmd)
        table.sort(result)

        return result
    end

    pick.start {
        source = {
            name = 'Files',
            items = get_items,
            show = show_dimmed_dir
        },
        mappings = {
            toggle_hidden = {
                char = '<C-h>',
                func = function ()
                    show_hidden = not show_hidden
                    pick.set_picker_items(get_items())
                end
            },
            toggle_sym = {
                char = '<C-s>',
                func = function ()
                    show_sym = not show_sym
                    pick.set_picker_items(get_items())
                end
            }
        }
    }
end

vim.keymap.set('n', '<leader>o', files_picker, {noremap = true, silent = true, desc = 'Find files'})
vim.keymap.set('n', '<leader>g', function() pick.builtin.grep_live() end, {noremap = true, silent = true, desc = 'Grep current directory'})

-- highlights
vim.api.nvim_set_hl(0, 'MiniPickBorder', {
    bg = vim.api.nvim_get_hl(0, {name = 'Normal'}).bg,
    update = true
})
vim.api.nvim_set_hl(0, 'MiniPickNormal', {
    bg = vim.api.nvim_get_hl(0, {name = 'Normal'}).bg,
    update = true
})
vim.api.nvim_set_hl(0, 'MiniPickPrompt', {
    bg = vim.api.nvim_get_hl(0, {name = 'Normal'}).bg,
    update = true
})
vim.api.nvim_set_hl(0, 'MiniPickPromptCaret', {
    bg = vim.api.nvim_get_hl(0, {name = 'Normal'}).bg,
    update = true
})
vim.api.nvim_set_hl(0, 'MiniPickPromptPrefix', {
    bg = vim.api.nvim_get_hl(0, {name = 'Normal',}).bg,
    update = true
})
