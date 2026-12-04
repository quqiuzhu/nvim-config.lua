local manager = require('common.manager')

local module_names = {
    'ide.autocomplete',
    'ide.format',
    'ide.lint',
    'ide.comment',
    'ide.git',
    'ide.debug',
    'ui.terminal',
    'ui.explorer',
    'ui.finder',
    'ui.statusbar',
    'ui.tab',
    'ui.theme',
    'ui.outline',
    'ui.quickfix',
    'ui.dashboard',
    'editor.enhance',
    'editor.tmux',
    'editor.translate'
}

require('common.option')
local m = manager:new(module_names)
m:init()
m:set_configs()
m:load_plugins()
