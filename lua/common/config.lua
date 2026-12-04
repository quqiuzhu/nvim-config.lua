local config = {}

function config:new()
    local o = {}
    setmetatable(o, {__index = self})
    return o
end

function config:global()
    local c = {}
    local os_name = vim.uv.os_uname().sysname
    local home = os.getenv('HOME')
    c.is_mac = os_name == 'Darwin'
    c.is_linux = os_name == 'Linux'
    c.is_windows = os_name == 'Windows'
    local path_sep = c.is_windows and '\\' or '/'
    c.vim_path = vim.fn.stdpath('config')
    c.path_sep = path_sep
    c.home = home
    c.data_dir = string.format('%s/site/', vim.fn.stdpath('data'))
    return c
end

function config:set_vars(conf) for k, v in pairs(conf) do vim.api.nvim_set_var(k, v) end end

function config:set_options(conf) for k, v in pairs(conf) do vim.api.nvim_set_option_value(k, v, {}) end end

--- set for current buffer
function config:set_buf_vars(conf) for k, v in pairs(conf) do vim.api.nvim_buf_set_var(0, k, v) end end

--- set for current buffer
function config:set_buf_options(conf) for k, v in pairs(conf) do vim.api.nvim_set_option_value(k, v, {buf = 0}) end end

return config
