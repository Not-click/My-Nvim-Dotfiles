return {
    {
        'echasnovski/mini.nvim',
        -- The configuration block runs AFTER the plugin is loaded.
        config = function()
            -- You MUST use require() to load the module into Lua.
            local statusline = require('mini.statusline')
            
            -- Now 'statusline' is the MiniStatusline module, and 'setup' is a valid function.
            statusline.setup { use_icons = true } 
        end
    }
}

