require('mini.jump2d').setup {
    labels = 'asdfghjklqwertyuiopzxcvbnm',
    view = {
        dim = true,
        n_steps_ahead = 2,
    },
    mappings = {
        start_jumping = '',
    },
}

-- i don't remember what exactly this tweaks but I remember it being super annoying in the default
vim.api.nvim_set_hl(0, "MiniJump2dSpot", {link = "MiniJump2dSpotUnique"})

-- jump to any char
vim.keymap.set( {'n', 'v', 'i'}, '<C-Space>', function()
    MiniJump2d.start(MiniJump2d.builtin_opts.single_character)
end, {desc = "Activate Jump2d"})

-- jump to the start of any word
vim.keymap.set('n', '<leader><leader>', function()
    MiniJump2d.start(MiniJump2d.builtin_opts.word_start)
end, {desc = 'Activate Jump2d, words only'})
