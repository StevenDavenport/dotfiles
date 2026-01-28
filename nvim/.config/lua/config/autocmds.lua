local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

autocmd("LspAttach", {
  group = augroup("UserLspKeymaps", { clear = true }),
  callback = function(event)
    local map = vim.keymap.set
    local opts = { buffer = event.buf }

    map("n", "gd", vim.lsp.buf.definition, opts)
    map("n", "gD", vim.lsp.buf.declaration, opts)
    map("n", "gi", vim.lsp.buf.implementation, opts)
    map("n", "gr", vim.lsp.buf.references, opts)
    map("n", "K", vim.lsp.buf.hover, opts)
    map("n", "<leader>rn", vim.lsp.buf.rename, opts)
    map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    map("n", "<leader>f", function()
      vim.lsp.buf.format({ async = true })
    end, opts)
  end,
})

autocmd("ColorScheme", {
  group = augroup("TransparentBackground", { clear = true }),
  callback = function()
    local hl = vim.api.nvim_set_hl
    hl(0, "Normal", { bg = "none" })
    hl(0, "NormalNC", { bg = "none" })
    hl(0, "SignColumn", { bg = "none" })
    hl(0, "EndOfBuffer", { bg = "none" })
  end,
})
