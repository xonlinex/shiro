{ pkgs, inputs, ... }:

{
  imports = [ inputs.lazyvim.homeManagerModules.default ];

  programs.lazyvim = {
    enable = true;

    extras = {
      lang = {
        nix.enable = true;
        java.enable = true;
        python.enable = true;
      };
    };

    extraPackages = with pkgs; [
      # Nix
      nil
      shfmt
      statix

      # Lua
      lua-language-server

      # Xml
      lemminx
      # Python
      pyright
      ruff
    ];

    config = {
      keymaps = ''
        -- Tmux Navigation
        local nvim_tmux_nav = require("nvim-tmux-navigation")

        vim.keymap.set("n", "<C-h>", nvim_tmux_nav.NvimTmuxNavigateLeft) -- Navigate to the left pane
        vim.keymap.set("n", "<C-j>", nvim_tmux_nav.NvimTmuxNavigateDown) -- Navigate to the bottom pane
        vim.keymap.set("n", "<C-k>", nvim_tmux_nav.NvimTmuxNavigateUp) -- Navigate to the top pane
        vim.keymap.set("n", "<C-l>", nvim_tmux_nav.NvimTmuxNavigateRight) -- Navigate to the right pane
      '';
    };

    plugins = {
      disabled = ''
        return {
          {
            "akinsho/bufferline.nvim",
            enabled = false,
          },
          {
            "folke/ts-comments.nvim",
            enabled = false,
          },
        }
      '';
      lualine = ''
        return {
          "nvim-lualine/lualine.nvim",
          opts = function(_, opts)
            local theme = require("lualine.themes.gruvbox")

            -- Fondo transparente en cada modo
            for _, mode in pairs(theme) do
              if mode.c then
                mode.c.bg = "NONE"
              end
              -- opcional: también la sección b (rama de git, diff)
              -- if mode.b then mode.b.bg = "NONE" end
            end

            opts.options = opts.options or {}
            opts.options.theme = theme

            -- LSP en lugar del reloj
            opts.sections = opts.sections or {}
            opts.sections.lualine_z = {
              {
                function()
                  local clients = vim.lsp.get_clients({
                    bufnr = vim.api.nvim_get_current_buf(),
                  })

                  if #clients == 0 then
                    return "LSP unavailable"
                  end

                  local names = {}

                  for _, client in ipairs(clients) do
                    table.insert(names, client.name)
                  end

                  table.sort(names)

                  return "LSP ~ " .. table.concat(names, ", ")
                end,
                icon = "",
              },
            }
          end,
        }
      '';
      tmux-navigator = ''
        return {
          "alexghergh/nvim-tmux-navigation",
        }
      '';
      colorizer = ''
        return {
          "catgoose/nvim-colorizer.lua",
          event = "BufReadPre",
          opts = {
            user_default_options = {
              names = false,
            },
          },
        }
      '';
      xml-lsp = ''
        return {
          "neovim/nvim-lspconfig",
          opts = {
            servers = {
              lemminx = {},
            },
          },
        }
      '';
      snacks = ''
        return {
          "folke/snacks.nvim",
          opts = {
            dashboard = {
              preset = {
                header = [[
        ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
        ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
        ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
        ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
        ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
        ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
                ]],
              },
              sections = {
                { section = "header" },
                { icon = " ", title = "Keymaps", section = "keys", indent = 2, padding = 1 },
                { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                { section = "startup" },
              },
            },
            picker = {
              hidden = true,
              ignored = false,
              sources = {
                files = {
                  hidden = true,
                  ignored = false,
                  exclude = { "target" },
                },
                explorer = {
                  hidden = true,
                  ignored = false,
                },
              },
            },
          }
        }
      '';
      colorscheme = ''
        return {
          {
            "folke/tokyonight.nvim",
            lazy = false,
            priority = 1000,
            opts = {
              style = "night",
              light_style = "day",
              transparent = true,
              styles = {
                sidebars = "transparent",
                floats = "transparent",
              },
              on_colors = function(colors)
                colors.bg_statusline = colors.none
              end,
            },
          },
          {
            "Aejkatappaja/sora",
            lazy = false,
            priority = 1000,
            opts = {
              transparent = true,
            },
          },
          {
            "ember-theme/nvim",
            name = "ember",
            priority = 1000,
            opts = {
              variant = "ember-auto",
              transparent = true,
            },
          },
          {
            "everviolet/nvim",
            name = "evergarden",
            priority = 1000,
            opts = {
              theme = {
                variant = "winter",
                accent = "green", -- MODE_VIM color
              },
              editor = {
                transparent_background = true,
              },
            },
          },
          {
            "rose-pine/neovim",
            name = "rose-pine",
            opts = {
              styles = {
                transparency = true,
              },
            },
          },
          {
            "webhooked/kanso.nvim",
            lazy = false,
            priority = 1000,
            opts = {
              transparent = true,
              background = {
                dark = "ink",
                light = "pearl",
              },
            },
          },
          {
            "Aejkatappaja/cendre",
            lazy = false,
            priority = 1000,
            config = function()
              require("cendre").setup({
                background = "hard", -- "hard" | "medium" | "soft"
                transparent = true;
                italic_virtual_text = false,
              })
            end,
          },
          {
            "ellisonleao/gruvbox.nvim",
            priority = 1000 ,
            config = true,
            opts = {
              transparent_mode = true,
            }
          },
          {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "ember-auto",
            },
          },
        }
      '';
      nix-lsp = ''
        return {
          "neovim/nvim-lspconfig",
          opts = {
            servers = {
              nil_ls = {
                settings = {
                  ["nil"] = {
                    nix = {
                      flake = {
                        autoArchive = true,
                        autoEvalInputs = true,
                      },
                    },
                  },
                },
              },
            },
          },
        }
      '';
      lint = ''
        return {
          "mfussenegger/nvim-lint",
          init = function()
            vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave" }, {
              pattern = "*.nix",
              callback = function()
                require("lint").try_lint()
              end,
            })
          end,
        }
      '';
    };
  };
}
