return {
  {
    "olivercederborg/poimandres.nvim",
    lazy = false,
    priority = 1000,

    config = function()
      require("poimandres").setup({
        bold_vert_split = false,
        dim_nc_background = false,
        disable_background = true,
        disable_float_background = false,
        disable_italics = false,
      })

      vim.cmd.colorscheme("poimandres")
    end,
  },
}
