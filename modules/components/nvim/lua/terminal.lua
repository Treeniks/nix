local osc7_sequence = '\x1b\x5d\x37\x3b'

local term_cd_sync_group = vim.api.nvim_create_augroup('TermCDSync', { clear = true })

vim.api.nvim_create_autocmd('TermRequest', {
    group = term_cd_sync_group,
    desc = 'Sync nvim cwd with shell cwd via OSC 7',
    -- allow triggering other autocmds
    -- in particular 'DirChanged' for direnv
    nested = true,
    callback = function(event)
        if string.sub(event.data.sequence, 1, 4) == osc7_sequence then
            local uri = vim.uri.parse(event.data.sequence:sub(5)) -- drop OSC7 sequence
            if not uri or uri.scheme ~= 'file' then return end
            if uri.host and not (
                    uri.host == '' or
                    uri.host == 'localhost' or
                    uri.host == vim.uv.os_gethostname()
                ) then
                return
            end

            uri.host = nil
            local dir = vim.uri.to_fname(uri)
            if vim.fn.isdirectory(dir) == 0 then return end

            vim.api.nvim_buf_set_var(event.buf, 'last_osc7_payload', dir)
            if vim.api.nvim_get_current_buf() == event.buf then
                vim.cmd.lcd(dir)
            end
        end
    end,
})

vim.api.nvim_create_autocmd({ 'BufEnter', 'WinEnter', 'DirChanged' }, {
    group = term_cd_sync_group,
    callback = function(_)
        if vim.b.last_osc7_payload ~= nil
            and vim.fn.isdirectory(vim.b.last_osc7_payload) == 1
        then
            vim.cmd.lcd(vim.b.last_osc7_payload)
        end
    end,
})
