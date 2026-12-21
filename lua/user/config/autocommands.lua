vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = vim.schedule_wrap(load_theme),
})

