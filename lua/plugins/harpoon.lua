local harpoon = require("harpoon")

harpoon.setup({
    settings = {
        save_on_toggle = true,
    },
})

-- Automatically add opened buffers to Harpoon.
vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        local bufname = vim.api.nvim_buf_get_name(0)

        -- Ignore unnamed buffers, directories, and cwd (".").
        if bufname == "" or bufname == "." or vim.fn.isdirectory(bufname) == 1 then
            return
        end

        local harpoon_list = harpoon:list()

        local exists = false
        for _, mark in ipairs(harpoon_list.items) do
            if mark.value == bufname then
                exists = true
                break
            end
        end

        if not exists and #harpoon_list.items < 5 then
            harpoon:list():add()
        end
    end,
})

vim.keymap.set("n", "<leader>a", function()
    harpoon:list():add()
end, { desc = "Harpoon current buffer" })

vim.keymap.set("n", "<C-b>", function()
    harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Open Harpoon quick menu" })

vim.keymap.set("n", "<leader>+", function()
    harpoon:list():select(1)
end, { desc = "Harpoon to buffer 1" })

vim.keymap.set("n", "<leader>[", function()
    harpoon:list():select(2)
end, { desc = "Harpoon to buffer 2" })

vim.keymap.set("n", "<leader>{", function()
    harpoon:list():select(3)
end, { desc = "Harpoon to buffer 3" })

vim.keymap.set("n", "<leader>(", function()
    harpoon:list():select(4)
end, { desc = "Harpoon to buffer 4" })

vim.keymap.set("n", "<leader>&", function()
    harpoon:list():select(5)
end, { desc = "Harpoon to buffer 5" })
