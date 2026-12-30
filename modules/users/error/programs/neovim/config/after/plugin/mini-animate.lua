local ani = require('mini.animate')

-- ripped from LazyVim
local mouse_scrolled = false
for _, scroll in ipairs({ "Up", "Down" }) do
    local key = "<ScrollWheel" .. scroll .. ">"
    vim.keymap.set({ "", "i" }, key, function()
        mouse_scrolled = true
        return key
    end, { expr = true })
end

ani.setup {
    cursor = { enable = false },
    resize = { enable = false },
    open = { enable = false },
    close = { enable = false },
    scroll = {
        subscroll = ani.gen_subscroll.equal {
            predicate = function (total_scroll)
                if mouse_scrolled then
                    mouse_scrolled = false
                    return false
                end
                return total_scroll > 1
            end
        }
    }
}
