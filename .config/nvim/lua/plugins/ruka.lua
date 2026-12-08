return {
    {
        "ruka-lang/ruka.nvim",
        ft = "ruka",
        build = function()
            require("ruka").build()
        end,
    },
}
