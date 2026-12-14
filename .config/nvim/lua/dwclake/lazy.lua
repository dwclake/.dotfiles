-- lazy.nvim: just the plugin manager (not the LazyVim distribution).
-- Every plugin is listed in lua/dwclake/plugins/*.lua.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    local out = vim.fn.system({
        "git", "clone", "--filter=blob:none", "--branch=stable",
        "https://github.com/folke/lazy.nvim.git", lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
        }, true, {})
        return
    end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = { { import = "dwclake.plugins" } },
    -- Plugins load at startup, as they did with packer, unless a spec says otherwise.
    defaults = { lazy = false },
    install = { colorscheme = { "rose-pine", "habamax" } },
    checker = { enabled = false },
    change_detection = { notify = false },
    ui = { border = "rounded" },
    performance = {
        rtp = {
            -- Keep netrw: <leader>pv opens it.
            disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
        },
    },
})
