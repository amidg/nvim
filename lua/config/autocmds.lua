-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Neovim only tails terminal output while the window's cursor is on the last
-- line (see |terminal|), so an unfocused terminal split freezes. Pin such
-- windows to the bottom as output arrives, unless their view was scrolled up.
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("term_tail", { clear = true }),
  callback = function(args)
    local prev = vim.api.nvim_buf_line_count(args.buf)
    vim.api.nvim_buf_attach(args.buf, false, {
      on_lines = function()
        local before, count = prev, vim.api.nvim_buf_line_count(args.buf)
        prev = count
        vim.schedule(function()
          if not vim.api.nvim_buf_is_valid(args.buf) then
            return
          end
          for _, win in ipairs(vim.fn.win_findbuf(args.buf)) do
            local info = vim.fn.getwininfo(win)[1]
            if win ~= vim.api.nvim_get_current_win() and info and info.botline >= before - 1 then
              pcall(vim.api.nvim_win_set_cursor, win, { count, 0 })
            end
          end
        end)
      end,
    })
  end,
})
