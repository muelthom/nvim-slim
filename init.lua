-- Requires Neovim 0.12
--
-- LSP servers need to be installed separately.
-- For file search with mini.pick ripgrep needs to be installed.

require("settings")
require("remaps")
require("plugins")

-- Enable LSP configurations present on the runtimepath (https://neovim.io/doc/user/options.html#'runtimepath').
vim.lsp.enable({
    "lua_ls",
    "pylsp"
})

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
    end,
})
vim.opt.completeopt = { "menuone", "noinsert", "popup", "fuzzy" }

-- Autoclose quickfix when an entry is selected.
vim.api.nvim_create_autocmd("FileType", {
    pattern = "qf",
    callback = function()
        vim.cmd([[nnoremap <buffer> <CR> <CR>:cclose<CR>]])
    end,
})

vim.diagnostic.config({
    virtual_text = { current_line = true },
    float = {
        border = "rounded",
        focusable = true,
        header = "",
        prefix = "",
        source = true,
        style = "minimal",
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "✘",
            [vim.diagnostic.severity.WARN] = "▼",
            [vim.diagnostic.severity.HINT] = "⚑",
            [vim.diagnostic.severity.INFO] = "»",
        },
    },
})

vim.cmd("colorscheme vague")
