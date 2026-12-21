return {
    {
        "nvim-treesitter/nvim-treesitter",
        event = { "BufReadPre", "BufNewFile" },
        build = ":TSUpdate",
        branch = "master",
        config = function()
            local treesitter = require("nvim-treesitter.configs")

            treesitter.setup({
                -- Enable syntax highlighting.
                highlight = {
                    enable = true,
                },
                -- Enable indentation.
                indent = {
                    enable = true,
                    disable = { "c", "cpp" },
                },
                -- Ensure these language parsers are installed.
                ensure_installed = {
                    "c",
                    "cpp",

                    "python",

                    "go",
                    "gosum",
                    "gomod",

                    "rust",

                    "lua",

                    "bash",

                    "json",
                    "yaml",

                    "latex",
                    "markdown",
                    "markdown_inline",

                    "vim",
                    "dockerfile",
                    "gitignore",
                },
                -- Auto install above language parsers.
                auto_install = true,
                incremental_selection = {
                    enable = true,
                    keymaps = {
                        init_selection = "<C-space>",
                        node_incremental = "<C-space>",
                        scope_incremental = false,
                        node_decremental = "<bs>",
                    },
                },
            })
        end,
    },
}
