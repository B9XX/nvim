-- ---------------------------------------------------------------------------------------------
-- Leader key
-- ---------------------------------------------------------------------------------------------

vim.g.mapleader = " "

-- ---------------------------------------------------------------------------------------------
-- Basic settings
-- ---------------------------------------------------------------------------------------------

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- ---------------------------------------------------------------------------------------------
-- Keymaps
-- ---------------------------------------------------------------------------------------------

local map = vim.keymap.set
map("n", "<leader>w", ":w<CR>", { desc = "Save" })
map("n", "<leader>q", ":q<CR>", { desc = "Quit" })

-- ---------------------------------------------------------------------------------------------
-- Install lazy.nvim if not present
-- ---------------------------------------------------------------------------------------------

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ---------------------------------------------------------------------------------------------
-- Plugins
-- ---------------------------------------------------------------------------------------------

require("lazy").setup({

  -- -------------------------------------------------------------------------------------------
  -- Syntax highlighting
  -- -------------------------------------------------------------------------------------------
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

  -- -------------------------------------------------------------------------------------------
  -- Statusline
  -- -------------------------------------------------------------------------------------------
  { "nvim-lualine/lualine.nvim", config = function()
      require("lualine").setup()
    end },

  -- -------------------------------------------------------------------------------------------
  -- File explorer
  -- -------------------------------------------------------------------------------------------
  { "nvim-tree/nvim-tree.lua", config = function()
      require("nvim-tree").setup()
      map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
    end },

  -- -------------------------------------------------------------------------------------------
  -- Telescope fuzzy finder
  -- -------------------------------------------------------------------------------------------
  { "nvim-telescope/telescope.nvim", tag = "0.1.5", dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local telescope = require("telescope")
      telescope.setup()
      map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
      map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
      map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
      map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })
    end },

  -- -------------------------------------------------------------------------------------------
  -- LSP support
  -- -------------------------------------------------------------------------------------------
  { "neovim/nvim-lspconfig", config = function()
      local lspconfig = require("lspconfig")
      lspconfig.pyright.setup {}  -- Python
      lspconfig.clangd.setup {} -- C
    end },

-- ---------------------------------------------------------------------------------------------
-- Colorscheme
-- ---------------------------------------------------------------------------------------------
{ "catppuccin/nvim", name = "catppuccin", priority = 1000, config = function()
    vim.cmd.colorscheme "catppuccin"
  end },

})
