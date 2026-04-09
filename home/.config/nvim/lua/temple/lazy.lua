require("lazy").setup({
  {
    "nvim-lua/plenary.nvim",
    lazy = true,
  },
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "classic",
      delay = 200,
      notify = false,
      icons = {
        mappings = false,
      },
      win = {
        border = "single",
      },
    },
  },
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "^" },
        changedelete = { text = "%" },
      },
      current_line_blame = false,
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "cpp",
        "diff",
        "dockerfile",
        "gitcommit",
        "go",
        "gomod",
        "gosum",
        "gowork",
        "html",
        "json",
        "javascript",
        "lua",
        "luadoc",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "rust",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
    },
    config = function(_, opts)
      require("nvim-treesitter").setup(opts)
    end,
  },
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    lazy = true,
  },
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-fzf-native.nvim",
    },
    opts = {
      defaults = {
        prompt_prefix = "RUN ",
        selection_caret = "> ",
        entry_prefix = "  ",
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
          prompt_position = "top",
          preview_width = 0.56,
        },
        file_ignore_patterns = {
          ".git/",
          "node_modules/",
          "dist/",
          "target/",
        },
        borderchars = {
          prompt = { "-", "|", "-", "|", "+", "+", "+", "+" },
          results = { "-", "|", "-", "|", "+", "+", "+", "+" },
          preview = { "-", "|", "-", "|", "+", "+", "+", "+" },
        },
      },
      pickers = {
        find_files = {
          hidden = true,
        },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
    end,
  },
  {
    "stevearc/oil.nvim",
    cmd = "Oil",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      default_file_explorer = true,
      columns = { "icon" },
      delete_to_trash = false,
      skip_confirm_for_simple_edits = true,
      view_options = {
        show_hidden = true,
      },
      keymaps = {
        ["<C-h>"] = false,
        ["<C-l>"] = false,
        ["q"] = "actions.close",
      },
    },
  },
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {
      ui = {
        border = "single",
        icons = {
          package_installed = "+",
          package_pending = ">",
          package_uninstalled = "-",
        },
      },
    },
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = { "lua_ls" },
      automatic_enable = false,
    },
  },
  {
    "L3MON4D3/LuaSnip",
    event = "InsertEnter",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)

      local ok_cmp, cmp = pcall(require, "cmp")
      if ok_cmp then
        local ok_cmp_autopairs, cmp_autopairs = pcall(require, "nvim-autopairs.completion.cmp")
        if ok_cmp_autopairs then
          cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
        end
      end
    end,
  },
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        completion = {
          completeopt = "menu,menuone,noinsert",
        },
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "path" },
        }, {
          { name = "buffer" },
        }),
        formatting = {
          fields = { "abbr", "kind", "menu" },
          format = function(entry, item)
            local menu = {
              buffer = "[BUF]",
              nvim_lsp = "[LSP]",
              path = "[PATH]",
              luasnip = "[SNIP]",
            }
            item.menu = menu[entry.source.name] or ""
            return item
          end,
        },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      local on_attach = function(_, bufnr)
        local function bufmap(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end

        bufmap("gd", vim.lsp.buf.definition, "Goto definition")
        bufmap("gD", vim.lsp.buf.declaration, "Goto declaration")
        bufmap("gr", vim.lsp.buf.references, "References")
        bufmap("gi", vim.lsp.buf.implementation, "Goto implementation")
        bufmap("K", vim.lsp.buf.hover, "Hover")
        bufmap("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        bufmap("<leader>ca", vim.lsp.buf.code_action, "Code action")
        bufmap("<leader>f", function()
          vim.lsp.buf.format({ async = true })
        end, "Format buffer")
      end

      local function setup_server(server_name, server)
        server.capabilities = capabilities
        server.on_attach = on_attach

        vim.lsp.config(server_name, server)

        local resolved = vim.lsp.config[server_name]
        local cmd = resolved and resolved.cmd

        if type(cmd) == "table" and type(cmd[1]) == "string" then
          if vim.fn.executable(cmd[1]) ~= 1 then
            return
          end
        end

        vim.lsp.enable(server_name)
      end

      local servers = {
        lua_ls = {
          settings = {
            Lua = {
              completion = { callSnippet = "Replace" },
              diagnostics = { globals = { "vim" } },
              workspace = { checkThirdParty = false },
              telemetry = { enable = false },
            },
          },
        },
      }

      for server_name, server in pairs(servers) do
        setup_server(server_name, server)
      end

      if vim.fn.executable("bash-language-server") == 1 then
        setup_server("bashls", {})
      end

      if vim.fn.executable("gopls") == 1 then
        setup_server("gopls", {})
      end

      if vim.fn.executable("pyright") == 1 then
        setup_server("pyright", {})
      end

      if vim.fn.executable("clangd") == 1 then
        setup_server("clangd", {})
      end
    end,
  },
}, {
  defaults = {
    lazy = true,
    version = false,
  },
  install = {
    colorscheme = {},
  },
  checker = { enabled = false },
  change_detection = { notify = false },
  ui = {
    border = "single",
  },
})
