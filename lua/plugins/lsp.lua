local cmp = require('cmp')
local lsp = require('lsp-zero')

cmp.setup({
  sources = {
    {name = 'nvim_lsp'},
  },
  snippet = {
    expand = function(args)
      -- You need Neovim v0.10 to use vim.snippet
      vim.snippet.expand(args.body)
    end,
  },
  mapping = {
    ['<Down>'] = cmp.mapping.select_next_item(),  -- 使用 Tab 键选择下一个补全项
    ['<Up>'] = cmp.mapping.select_prev_item(),  -- 使用 Shift+Tab 键选择上一个补全项
    ['<CR>'] = cmp.mapping.confirm({ select = true }),  -- 使用 Enter 键确认补全
    ['<C-e>'] = cmp.mapping.close(),  -- 使用 Ctrl+e 关闭补全菜单
  }
})

-- 绑定 LSP 的快捷键和设置
lsp.on_attach(function(client, bufnr)
    local opts = {buffer = bufnr, remap = false}
    -- 跳转到定义
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    -- 查看引用
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    -- 显示悬浮文档
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
end)

lsp.setup()
