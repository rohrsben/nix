local sc = require('mini.statuscolumn')

sc.setup {
    content = sc.gen_content.main {
        { format = 's=lf', sep = ' ' },
        { ltype = 'virt', lnum = '•' },
        { ltype = 'wrap', lnum = '↳' },
    }
}
