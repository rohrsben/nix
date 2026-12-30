require('mini.snippets').setup {
    snippets = {
        require('mini.snippets').gen_loader.from_lang()
    },
    mappings = { expand = '', jump_next = '', jump_prev = '' },
    expand = {
        select = function (s, i)
            require('blink.cmp').cancel()
            vim.schedule(function() MiniSnippets.default_select(s, i) end)
        end
    }
}

-- exit snippet sessions on entering normal mode
vim.api.nvim_create_autocmd('User', {
    pattern = 'MiniSnippetsSessionStart',
    callback = function ()
        vim.api.nvim_create_autocmd('ModeChanged', {
            pattern = '*:n',
            once = true,
            callback = function ()
                while MiniSnippets.session.get() do
                    MiniSnippets.session.stop()
                end
            end
        })
    end
})

-- exit snippets upon reaching final tabstop
vim.api.nvim_create_autocmd('User', {
    pattern = 'MiniSnippetsSessionJump',
    callback = function (args)
        if args.data.tabstop_to == '0' then MiniSnippets.session.stop() end
    end
})
