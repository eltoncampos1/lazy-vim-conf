return {
  {
    "VonHeikemen/lsp-zero.nvim",
    branch = "v3.x",
    dependencies = {
      { "williamboman/mason.nvim" },
      { "williamboman/mason-lspconfig.nvim" },
      { "neovim/nvim-lspconfig" },
      { "hrsh7th/nvim-cmp" },
      { "hrsh7th/cmp-nvim-lsp" },
      { "L3MON4D3/LuaSnip" },
    },
    config = function()
      local lsp_zero = require("lsp-zero")

      -- ⚙️ Configuração básica
      lsp_zero.extend_lspconfig()

      -- 👇 Aqui definimos os servidores LSP a instalar
      require("mason").setup({})
      require("mason-lspconfig").setup({
        ensure_installed = {
          "tsserver",
          "rust_analyzer",
          "elixirls",
          "eslint",
        },
        handlers = {
          lsp_zero.default_setup,
        },
      })

      -- 🧠 Configuração do nvim-cmp
      local cmp = require("cmp")
      local cmp_select = { behavior = cmp.SelectBehavior.Select }

      cmp.setup({
        mapping = cmp.mapping.preset.insert({
          ["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
          ["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
          ["<C-y>"] = cmp.mapping.confirm({ select = true }),
          ["<C-Space>"] = cmp.mapping.complete(),
        }),
        sources = {
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        },
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
      })

      -- 🔧 on_attach com keymaps
      lsp_zero.on_attach(function(client, bufnr)
        local opts = { buffer = bufnr, remap = false }
        local keymap = vim.keymap.set

        keymap("n", "gd", vim.lsp.buf.definition, opts)
        keymap("n", "K", vim.lsp.buf.hover, opts)
        keymap("n", "<leader>vws", vim.lsp.buf.workspace_symbol, opts)
        keymap("n", "<leader>vd", vim.diagnostic.open_float, opts)
        keymap("n", "[d", vim.diagnostic.goto_next, opts)
        keymap("n", "]d", vim.diagnostic.goto_prev, opts)
        keymap("n", "<leader>vca", vim.lsp.buf.code_action, opts)
        keymap("n", "<leader>vrr", vim.lsp.buf.references, opts)
        keymap("n", "<leader>vrn", vim.lsp.buf.rename, opts)
        keymap("i", "<C-h>", vim.lsp.buf.signature_help, opts)
      end)

      vim.diagnostic.config({
        virtual_text = true,
      })
    end,
  },
}

