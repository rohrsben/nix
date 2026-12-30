local ani = require('mini.animate')

ani.setup {
    cursor = {
        timing = ani.gen_timing.linear { duration = 200, unit = 'total' },
    },
    resize = { enable = false },
    open = { enable = false },
    close = { enable = false }
}
