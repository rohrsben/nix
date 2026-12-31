local function gh(name)
    return 'https://github.com/' .. name
end

vim.api.nvim_create_autocmd('PackChanged', {
    callback = function (info)
        local name = info.data.spec.name
        local kind = info.data.kind
        if name == 'blink.cmp' and kind ~= 'deleted' then
            vim.notify('Building blink')
            local result = vim.system({'nix', 'run', '.#build-plugin'}, {cwd = info.data.path}):wait()
            if result.code == 0 then
                vim.notify('Finished building')
            else
                vim.notify('Oopsy woopsy bloopsy foopsy')
            end
        end
    end
})


vim.pack.add {
    gh('XXiaoA/atone.nvim'),
    {
        src = gh('saghen/blink.cmp'),
        version = 'v1.10.2'
    },
    gh('sainnhe/everforest'),
    gh('j-hui/fidget.nvim'),
    gh('chrisgrieser/nvim-lsp-endhints'),
    gh('MagicDuck/grug-far.nvim'),
    gh('nvim-mini/mini.nvim'),
    gh('gennaro-tedesco/nvim-peekup'),
    gh('rachartier/tiny-inline-diagnostic.nvim'),
    gh('nvim-treesitter/nvim-treesitter'),
    gh('sindrets/winshift.nvim'),
    gh('mfussenegger/nvim-dap'),
    {
        src = gh('igorlfs/nvim-dap-view'),
        version = vim.version.range('1.*'),
    },
    gh('mrcjbk/rustaceanvim'),

    -- TODO disabling until https://github.com/HiPhish/rainbow-delimiters.nvim/pull/229
    -- gh('HiPhish/rainbow-delimiters.nvim'),
    {
        src = gh('cxwc/rainbow-delimiters.nvim'),
        version = 'fix-vim-query-v2-grammar',
    }
}
