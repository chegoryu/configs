return {
    -- Vs-code like icons.
    "nvim-tree/nvim-web-devicons",
    config = function()
        require("nvim-web-devicons").set_icon({
            -- Fix some weird icons.
            toml = {
                icon = "",
                color = "#6d8086",
                cterm_color = "66",
                name = "Toml",
            },
        })
    end,
}
