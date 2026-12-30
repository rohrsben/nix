require('mini.pairs').setup {
    mappings = {
        ['('] = { action = 'open', pair = '()', neigh_pattern = '[^\\][%)%]%}%s]' },
        ['['] = { action = 'open', pair = '[]', neigh_pattern = '[^\\][%)%]%}%s]' },
        ['{'] = { action = 'open', pair = '{}', neigh_pattern = '[^\\][%)%]%}%s]' },

        [')'] = { action = 'close', pair = '()', neigh_pattern = '[^\\][%)%s]' },
        [']'] = { action = 'close', pair = '[]', neigh_pattern = '[^\\][%]%s]' },
        ['}'] = { action = 'close', pair = '{}', neigh_pattern = '[^\\][%}%s]' },

        ['"'] = { action = 'closeopen', pair = '""', neigh_pattern = '[%[%]%(%){}%s][%[%]%(%){}%s]', register = { cr = false } },
        ["'"] = { action = 'closeopen', pair = "''", neigh_pattern = '[%[%]%(%){}%s][%[%]%(%){}%s]', register = { cr = false } },
        ['`'] = { action = 'closeopen', pair = '``', neigh_pattern = '[%[%]%(%){}%s][%[%]%(%){}%s]', register = { cr = false } },
    },
}
