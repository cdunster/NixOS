local M = {}

M.config = function()
    require('overseer').setup()

    require('which-key').add({
        { '<leader>t',  group = '+tasks' },
        { '<leader>tr', require('overseer').run_task, desc = 'Show list of runnable tasks' },
        { '<leader>tt', require('overseer').open,     desc = 'Open list of running or ran tasks' },
    })
end

return M
