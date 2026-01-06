return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate", -- Atualiza parsers automaticamente após instalar
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "c",
        "javascript",
        "typescript",
        "elixir",
        "rust",
        "html",
        "lua",
        "vim",
        "vimdoc",
        "query",
      },
      sync_install = false,
      auto_install = true,
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
    })
  end,
}

