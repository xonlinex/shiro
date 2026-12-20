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
      # lualine = ''
      #   return {
      #     {
      #       "nvim-lualine/lualine.nvim",
      #       opts = function(_, opts)
      #         -- Separadores internos
      #         opts.options.component_separators = {
      #           left = "›",
      #           right = "‹",
      #         }
      #
      #         -- Separadores entre secciones
      #         opts.options.section_separators = {
      #           left = "",
      #           right = "",
      #         }
      #
      #         -- Extremo redondeado izquierdo
      #         opts.sections.lualine_a[1] = {
      #           opts.sections.lualine_a[1],
      #           separator = {
      #             left = "",
      #           },
      #         }
      #
      #         -- LSP en lugar del reloj
      #         opts.sections.lualine_z = {
      #           {
      #             function()
      #               local clients = vim.lsp.get_clients({
      #                 bufnr = vim.api.nvim_get_current_buf(),
      #               })
      #
      #               if #clients == 0 then
      #                 return "LSP unavailable"
      #               end
      #
      #               local names = {}
      #
      #               for _, client in ipairs(clients) do
      #                 table.insert(names, client.name)
      #               end
      #
      #               table.sort(names)
      #
      #               return "LSP ~ " .. table.concat(names, ", ")
      #             end,
      #             icon = "",
      #             separator = {
      #               right = "",
      #             },
      #           },
      #         }
      #       end,
      #     },
      #   }
      # '';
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
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "tokyonight",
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
