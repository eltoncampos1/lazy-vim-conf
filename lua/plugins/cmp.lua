return {
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require("cmp")
      local cmp_select = { behavior = cmp.SelectBehavior.Select }

      opts.mapping = vim.tbl_extend("force", opts.mapping or {}, {
        ["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
        ["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
        ["<C-y>"] = cmp.mapping.confirm({ select = true }),
        ["<C-Space>"] = cmp.mapping.complete(),
      })

      opts.mapping["<Tab>"] = nil
      opts.mapping["<S-Tab>"] = nil
    end,
  },
}

