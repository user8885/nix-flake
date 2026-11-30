vim.pack.add({
    -- plenary is a dep of harpoon DO NOT REMOVE OR THINGS WILL BREAK
    -- 0-0
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/theprimeagen/harpoon" },
    --

    { src = "https://github.com/nvim-telescope/telescope.nvim" },

    --{ src = "https://github.com/rose-pine/neovim" },
    --{ src = "https://github.com/Mofiqul/dracula.nvim" },
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },

    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },

    { src = "https://github.com/tpope/vim-fugitive" },
    { src = "https://github.com/mbbill/undotree" },

    { src = "https://github.com/neovim/nvim-lspconfig" },
})
