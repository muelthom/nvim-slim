vim.pack.add({
    { src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-mini/mini.pick" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    { src = "https://github.com/vague-theme/vague.nvim" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/folke/which-key.nvim" },
    { src = "https://github.com/christoomey/vim-tmux-navigator" },
})

require("plugins.mini-pick")
require("plugins.harpoon")
require("plugins.mason")
require("plugins.which-key")
