{ pkgs, config, ... }:
let
  cole = {
    bg = "#0c0c0c";
    fg = "#f2e6cf";
    fgMuted = "#858585";
    gray = "#121212";
    brightGray = "#1c1c1c";
    darkGray = "#0f0f0f";
    border = "#5b5b5b";
    black = "#101010";
    red = "#cc5d4b";
    green = "#2e9969";
    yellow = "#b38d59";
    blue = "#6179c2";
    purple = "#ab78ab";
    cyan = "#33919c";
    white = "#a5a5a5";
    brightBlack = "#3d3d3d";
    brightRed = "#d96857";
    brightGreen = "#66cc69";
    brightYellow = "#cc9b52";
    brightBlue = "#5582c2";
    brightPurple = "#bf86bf";
    brightCyan = "#73bfbf";
    brightWhite = "#cdcdcd";
  };
in
{
  targets.darwin.linkApps.enable = false;
  targets.darwin.copyApps.enable = false;

  home.stateVersion = "26.05";
  home.username = "kylehuang";
  home.homeDirectory = "/Users/kylehuang";
  home.enableNixpkgsReleaseCheck = false;

  accounts.email.accounts.personal = {
    primary = true;
    realName = "T. K. Huang";
    address = "kyle@thekylehuang.org";

    userName = "thekylehuang@gmail.com";
    passwordCommand = "${pkgs.pass}/bin/pass show email/gmail";
    imap = {
      host = "imap.gmail.com";
      port = 993;
    };

    smtp = {
      host = "mail.smtp2go.com";
      port = 465;
    };
    msmtp = {
      enable = true;
      extraConfig = {
        user = "personal-domain";
        passwordeval = "${pkgs.pass}/bin/pass show email/smtp2go";
        auth = "plain";
      };
    };

    aerc = {
      enable = true;
      extraAccounts = {
        default = "INBOX";
        copy-to = "[Gmail]/Sent Mail";
        archive = "[Gmail]/All Mail";
        outgoing = "${pkgs.msmtp}/bin/msmtp --read-envelope-from --read-recipients";
      };
    };
  };

  programs.msmtp = {
    enable = true;
  };

  programs.password-store = {
    enable = true;
  };

  programs.aerc = {
    enable = true;
    extraConfig = {
      general = {
        unsafe-accounts-conf = true;
      };
      viewer = {
        alternatives = "text/html,text/plain";
      };
      filters = {
        "text/plain" = "colorize";
        "text/html" = "html | colorize";
        "text/calendar" = "calendar";
        "message/delivery-status" = "colorize";
        "message/rfc822" = "colorize";
      };
      ui = {
        styleset-name = "cole";
      };
    };

    stylesets.cole = ''
      *.default=true
      *.normal=true

      default.fg=${cole.fg}
      default.bg=${cole.bg}

      title.fg=${cole.black}
      title.bg=${cole.yellow}
      header.fg=${cole.yellow}
      header.bold=true

      *.selected.fg=${cole.black}
      *.selected.bg=${cole.yellow}

      tab.fg=${cole.fgMuted}
      tab.bg=${cole.gray}
      tab.selected.fg=${cole.black}
      tab.selected.bg=${cole.yellow}
      border.fg=${cole.border}

      msglist_read.fg=${cole.fgMuted}
      msglist_unread.fg=${cole.fg}
      msglist_unread.bold=true
      msglist_flagged.fg=${cole.red}
      msglist_marked.bg=${cole.brightBlack}

      statusline_default.bg=${cole.gray}
      statusline_error.fg=${cole.red}
      statusline_success.fg=${cole.green}

      [viewer]
      url.fg=${cole.blue}
      url.underline=true
      header.fg=${cole.yellow}
      signature.fg=${cole.fgMuted}
      quote_*.fg=${cole.cyan}
      diff_add.fg=${cole.green}
      diff_del.fg=${cole.red}
    '';
  };

  programs.btop = {
    enable = true;
    settings = {
      theme_background = false;
      color_theme = "TTY";
    };
  };
  
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    silent = true;
  };

  programs.fastfetch = {
    enable = true;
    settings = {
      display = {
        color = {
          keys = "yellow";
          title = "39";
          separator = "yellow";
        };
      };
      logo = {
        source = "nixos";
        padding = {
          right = 6;
          top = 1;
        };
      };
      modules = [
        "break"
        "break"
        "break"
        "break"
        "break"
        "title"
        "separator"
        "os"
        "kernel"
        "uptime"
        "shell"
        "de"
        "terminal"
        "cpu"
        "gpu"
        "break"
        "colors"
      ];
    };
  };

  programs.fzf = {
    enable = true;
  };

  programs.git = {
    enable = true;
    package = pkgs.gitFull;
    signing = {
      key = "848B77EBF40D45C8EB95679D2FFB6BEF80136423";
      signByDefault = true;
    };
    settings = {
      user = {
        name = config.accounts.email.accounts.personal.realName;
        email = config.accounts.email.accounts.personal.address;
      };

      init = {
        defaultBranch = "main";
      };
      sendemail = {
        identity = "personal";
      };
    };
  };

  programs.gpg = {
    enable = true;
  };
 
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
  };

  programs.iamb = {
    enable = true;
    settings = {
      default_profile = "personal";
      profiles.personal = {
        user_id = "@thekylehuang:mozilla.org";
        url = "https://mozilla.modular.im";
      };
      layout = {
        style = "config";
        tabs = [
          { window = "iamb://rooms"; }
        ];
      };
      settings = {
        username_display = "displayname";
        image_preview = {
          protocol = {
            type = "kitty";
          };
          size = {
            height = 10;
            width = 66;
          };
        };
      };
    };
  };

  programs.lazygit = {
    enable = true;
  };

  programs.neovim = {
    enable = true;

    plugins = with pkgs.vimPlugins; [
      blink-cmp
      nvim-lspconfig
      cole-nvim
      lualine-nvim
      oil-nvim
      fzf-lua
      dashboard-nvim
      friendly-snippets
      mini-nvim

      (nvim-treesitter.withPlugins (p: with p; [
        astro
        css
        haskell
        javascript
        nix
        objc
        python
        rust
        slang
        svelte
        tsx
        typescript
      ]))
    ];
    initLua = ''
      vim.g.mapleader = " "
      
      vim.o.number = true
      vim.o.relativenumber = true
      vim.o.scrolloff = 8
      vim.o.winborder = "rounded"
      
      vim.o.wrap = true
      vim.o.linebreak = true

      vim.o.tabstop = 2
      vim.o.shiftwidth = 2
      vim.o.softtabstop = 2
      vim.o.expandtab = true
      vim.o.autoindent = true

      vim.o.clipboard = "unnamedplus"
      vim.o.swapfile = false

      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "metal", "objc", "python", "rust" },
        callback = function()
          vim.opt_local.tabstop = 4
          vim.opt_local.shiftwidth = 4
          vim.opt_local.softtabstop = 4
        end,
      })

      vim.filetype.add({
        extension = {
          m = "objc",
          metal = "metal",
        },
      })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })

      vim.diagnostic.config({virtual_text = true, signs = false})

      local cole = {
        normal = {
          a = {bg = "${cole.blue}", fg = "${cole.black}", gui = 'bold'},
          b = {bg = "${cole.gray}", fg = "${cole.fg}"},
          c = {bg = "${cole.gray}", fg = "${cole.fg}"},
        },
        insert = {
          a = {bg = "${cole.green}", fg = "${cole.black}", gui = 'bold'},
          b = {bg = "${cole.gray}", fg = "${cole.fg}"},
          c = {bg = "${cole.gray}", fg = "${cole.fg}"},
        },
        visual = {
          a = {bg = "${cole.yellow}", fg = "${cole.black}", gui = 'bold'},
          b = {bg = "${cole.gray}", fg = "${cole.fg}"},
          c = {bg = "${cole.gray}", fg = "${cole.fg}"},
        },
        replace = {
          a = {bg = "${cole.red}", fg = "${cole.black}", gui = 'bold'},
          b = {bg = "${cole.gray}", fg = "${cole.fg}"},
          c = {bg = "${cole.gray}", fg = "${cole.fg}"},
        },
        command = {
          a = {bg = "${cole.purple}", fg = "${cole.black}", gui = 'bold'},
          b = {bg = "${cole.gray}", fg = "${cole.fg}"},
          c = {bg = "${cole.gray}", fg = "${cole.fg}"},
        },
        inactive = {
          a = {bg = "${cole.brightGray}", fg = "${cole.fg}", gui = 'bold'},
          b = {bg = "${cole.darkGray}", fg = "${cole.fg}"},
          c = {bg = "${cole.darkGray}", fg = "${cole.fg}"},
        },
      }

      vim.api.nvim_set_hl(0, "WinSeparator", { bg = "${cole.bg}", fg = "${cole.border}" })

      local dashArt = [[
       ██████╗ ██╗   ██╗███████╗██████╗ ████████╗██╗   ██╗██████╗ ███████╗
      ██╔═══██╗██║   ██║██╔════╝██╔══██╗╚══██╔══╝██║   ██║██╔══██╗██╔════╝
      ██║   ██║██║   ██║█████╗  ██████╔╝   ██║   ██║   ██║██████╔╝█████╗  
      ██║   ██║╚██╗ ██╔╝██╔══╝  ██╔══██╗   ██║   ██║   ██║██╔══██╗██╔══╝  
      ╚██████╔╝ ╚████╔╝ ███████╗██║  ██║   ██║   ╚██████╔╝██║  ██║███████╗
       ╚═════╝   ╚═══╝  ╚══════╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝╚══════╝
      ]]

      vim.cmd.colorscheme("cole")

      require("fzf-lua").setup({
        defaults = {
          file_icons = false,
          git_icons = false,
        },
      })

      vim.keymap.set("n", "<leader>ff", function() require("fzf-lua").files() end, { desc = "Find files" })
      vim.keymap.set("n", "<leader>fg", function() require("fzf-lua").live_grep() end, { desc = "Live grep" })

      require("mini.pairs").setup()

      require("lualine").setup {
        options = {
          theme = cole,
          icons_enabled = false,
          section_separators = "",
          component_separators = "",
        },
        sections = {
          lualine_a = {"mode"},
          lualine_b = {"filename"},
          lualine_c = {},
          lualine_x = {},
          lualine_y = {"location"},
          lualine_z = {"filetype"}
        },
        inactive_sections = {
          lualine_a = {"filetype"},
          lualine_b = {"encoding"},
          lualine_c = {},
          lualine_x = {},
          lualine_y = {"progress"},
          lualine_z = {"location"}
        },
      }

      require("oil").setup {
        columns = { "permissions", "size", "mtime" },
        view_options = {
          show_hidden = true,
          is_always_hidden = function(name, bufnr)
            return name == ".."
          end,
        },
      }

      vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", { desc = "Open file explorer" })

      require("dashboard").setup {
        theme = "doom",
        config = {
          header = vim.split(dashArt, "\n"),
          center = {
            {
              desc = "New file",
              key = "e",
              key_format = " %s",
              action = "enew"
            },
            {
              desc = "Open Config",
              key = "c",
              key_format = " %s",
              action = "e ~/.config/overture/modules/home.nix"
            }
          },
          footer = { "\"Whatever undefined behavior that exists without my knowledge exists without my consent.\"" },
          vertical_center = true,
        },
      }

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "dashboard",
        callback = function()
          vim.wo[0][0].fillchars = "eob: "
        end,
      })

      vim.api.nvim_set_hl(0, "DashboardHeader", { fg = "${cole.yellow}", bold = true })
      vim.api.nvim_set_hl(0, "DashboardDesc", { fg = "${cole.fg}"})
      vim.api.nvim_set_hl(0, "DashboardKey", { fg = "${cole.red}"})
      vim.api.nvim_set_hl(0, "DashboardFooter", { fg = "${cole.purple}", italic = true })

      require("blink.cmp").setup {
        keymap = { preset = "default" },
        completion = {
          documentation = { auto_show = true },
          menu = {
            scrollbar = false,
            draw = {
              columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } },
            },
          },
        },
        snippets = { preset = "default" },
        sources = { default = { "lsp", "path", "snippets", "buffer" } },
      }

      vim.api.nvim_set_hl(0, "Pmenu", { bg = "${cole.bg}", fg = "${cole.fg}" })
      
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local servers = {
        clangd = "clangd",
        hls = "haskell-language-server-wrapper",
        nixd = "nixd",
        pyright = "pyright",
        rust_analyzer = "rust-analyzer",
        slangd = "slangd",
        svelte = "svelteserver",
        tailwindcss = "tailwindcss-language-server",
        tinymist = "tinymist",
        ts_ls = "typescript-language-server",
      }
      
      for name, binary in pairs(servers) do
        if vim.fn.executable(binary) == 1 then
          vim.lsp.enable(name)
        end
      end
    '';
  };

  programs.opencode = {
    enable = true;
    settings = {
      permission = {
        edit = "ask";
        bash = "ask";
      };
    };
  };

  services.paneru = {
    enable = true;
    settings = {
      options = {
        create_virtual_workspace_automatically = true;
        reap_empty_workspaces = true;
        menubar_height = 0;
        sliver_width = 1;
        animation_speed = 20.0;
        focus_follows_mouse = false;
        mouse_follows_focus = false;
        preset_column_widths = [ 0.4 0.5 0.6 ];
      };

      decorations = {
        workspace_popup_status = false;
        menu = {
          enabled = false;
        };
      };

      padding = {
        top = 8;
        right = 8;
        bottom = 8;
        left = 8;
      };

      bindings = {
        window_focus_west = "lalt - h";
        window_focus_east = "lalt - l";
        window_focus_north = "lalt - k";
        window_focus_south = "lalt - j";

        window_swap_west = "lalt + shift - h";
        window_swap_east = "lalt + shift - l";

        window_virtual_north = "lalt + lcmd - k";
        window_virtual_south = "lalt + lcmd - j";
        window_virtualmove_north = "lalt + lcmd + lshift - k";
        window_virtualmove_south = "lalt + lcmd + lshift - j";

        window_center = "lalt - c";
        window_fullwidth = "lalt - f";
        window_resize = "lalt - r";

        window_manage = "lalt-v";
        window_focus_unmanaged = "lalt + shift - v";

        window_copyrule = "lalt - o";
        quit = "lcmd + lalt - q";
      };

      windows = {
        default = {
          title = ".*";
          horizontal_padding = 8;
          vertical_padding = 8;
        };
        dialogs = {
          title = ".*";
          subrole = "AXDialog";
          floating = true;
        };
        zen-pip = {
          title = "^Picture-in-Picture$";
          bundle_id = "app.zen-browser.zen";
          floating = true;
        };
        finder-copy = {
          title = "^Copy$";
          bundle_id = "com.apple.finder";
          floating = true;
        };
        logic = {
          title = "^(Delete|Rename Screenset)$";
          bundle_id = "com.apple.logic10";
          floating = true;
        };
        calendar = {
          title = "^(.{0,7}|.{9,}|[^C].{7}|C[^a].{6}|Ca[^l].{5}|Cal[^e].{4}|Cale[^n].{3}|Calen[^d].{2}|Calend[^a].|Calenda[^r])$";
          bundle_id = "com.apple.iCal";
          floating = true;
        };
      };
    };
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      format = ''
      $directory$git_branch$git_status
      $character
      '';
      directory = {
        style = "${cole.fg}";
        format = "[$path]($style)[$read_only]($read_only_style) ";
      };
      git_branch = {
        format = "[git:$branch](${cole.fgMuted}) ";
      };
      git_status = {
        style = "${cole.fgMuted}";
      };
      character = {
        format = "$symbol ";
        success_symbol = "[󰘧](${cole.yellow}) ";
        error_symbol = "[󱄅](${cole.red}) ";
      };
    };
  };

  programs.tmux = {
    enable = true;
    keyMode = "vi";
    extraConfig = ''
      set -g @plugin 'tmux-plugins/tpm'
      set -g @plugin 'thekylehuang/cole-tmux'
        
      unbind '"'
      unbind %
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"

      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R

      bind H resize-pane -L 5
      bind J resize-pane -D 5
      bind K resize-pane -U 5
      bind L resize-pane -R 5

      run '~/.tmux/plugins/tpm/tpm'
    '';
  };

  programs.w3m = {
    enable = true;
  };
  
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;

    flavors = {
      cole = pkgs.writeTextDir "flavor.toml" ''
        [app]
        overall = { bg = "${cole.bg}" }

        [mgr]
        cwd = { fg = "${cole.yellow}" }
        find_keyword = { fg = "${cole.fg}", bg = "${cole.yellow}", bold = true }
        symlink_target = { fg = "${cole.brightBlack}", italic = true }
        marker_copied = { bg = "${cole.green}" }
        marker_cut = { bg = "${cole.red}" }
        marker_marked = { bg = "${cole.blue}" }
        marker_selected = { bg = "${cole.yellow}" }
        marker_symbol = "│"
        count_copied = { fg = "${cole.bg}", bg = "${cole.green}" }
        count_cut = { fg = "${cole.bg}", bg = "${cole.red}" }
        count_selected = { fg = "${cole.bg}", bg = "${cole.yellow}" }
        border_symbol = "╎"
        border_style = { fg = "${cole.border}" }

        [indicator]
        current = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }
        parent = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }
        preview = { fg = "${cole.bg}", bg = "${cole.yellow}", underline = true }
        padding = { open = "█", close = "█" }

        [mode]
        normal_main = { fg = "${cole.bg}", bg = "${cole.blue}", bold = true }
        normal_alt = { fg = "${cole.fg}", bg = "${cole.brightBlack}" }
        select_main = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }
        select_alt = { fg = "${cole.fg}", bg = "${cole.brightBlack}" }
        unset_main = { fg = "${cole.bg}", bg = "${cole.red}", bold = true }
        unset_alt = { fg = "${cole.fg}", bg = "${cole.brightBlack}" }

        [tabs]
        active = { fg = "${cole.gray}", bg = "${cole.yellow}" }
        inactive = { fg = "${cole.fg}", bg = "${cole.gray}" }
        sep_inner = { open = " ", close = " " }
        sep_outer = { open = " ", close = " " }

        [status]
        overall = { fg = "${cole.fg}", bg = "${cole.gray}" }
        sep_left = { open = "", close = "" }
        sep_right = { open = "", close = "" }
        perm_type = { fg = "${cole.fg}" }
        perm_read = { fg = "${cole.fg}" }
        perm_write = { fg = "${cole.fg}" }
        perm_exec = { fg = "${cole.fg}" }
        perm_sep = { fg = "${cole.fg}" }

        [confirm]
        border = { fg = "${cole.border}" }
        title = { fg = "${cole.yellow}" }
        btn_yes = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }
        btn_labels = [ "  [Y]es  ", "  (N)o  " ]

        [spot]
        border = { fg = "${cole.border}" }
        title = { fg = "${cole.yellow}" }
        tbl_col = { fg = "${cole.blue}" }
        tbl_cell = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }

        [pick]
        border = { fg = "${cole.border}" }
        active = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }
        inactive = { fg = "${cole.brightBlack}" }

        [input]
        border = { fg = "${cole.border}" }
        title = { fg = "${cole.yellow}" }
        selected = { fg = "${cole.bg}", bg = "${cole.yellow}" }

        [cmp]
        border = { fg = "${cole.border}" }
        active = { fg = "${cole.bg}", bg = "${cole.yellow}" }
        icon_file = "  "
        icon_folder = "  "
        icon_command = "  "

        [tasks]
        border = { fg = "${cole.border}" }
        title = { fg = "${cole.yellow}" }
        hovered = { fg = "${cole.bg}", bg = "${cole.yellow}", bold = true }

        [which]
        cols = 3
        cand = { fg = "${cole.yellow}" }
        desc = { fg = "${cole.yellow}" }
        separator = "  "

        [help]
        border = { fg = "${cole.border}" }
        chord = { fg = "${cole.yellow}" }
        hovered = { fg = "${cole.bg}", bold = true, bg = "${cole.yellow}" }

        [notify]
        title_info = { fg = "${cole.fg}" }
        title_warn = { fg = "${cole.fg}" }
        title_error = { fg = "${cole.fg}" }
        icon_info = ""
        icon_warn = ""
        icon_error = ""

        [filetype]
        rules = [
          { url = "*/", is = "hidden", fg = "${cole.fgMuted}" },
          { url = "*", is = "hidden", fg = "${cole.fgMuted}" },
          { url = "*/", fg = "${cole.fg}" },
          { url = "*", fg = "${cole.fg}" },
        ]

        [icon]
        globs = []
        dirs = []
        files = []
        exts = []
        conds = []
      '';
    };

    theme = {
      flavor = {
        dark = "cole";
        light = "cole";
      };
    };

    settings = {
      mgr = {
        show_symlink = true;
        sort_by = "natural";
      };
    };

    initLua = ''
      Entity:children_add(function(self)
        return self._file.cha.is_dir and "/" or ""
      end, 4100)
    '';
  };

  programs.yt-dlp = {
    enable = true;
  };

  programs.zsh = {
    enable = true;
    syntaxHighlighting.enable = true;
    autosuggestion.enable = true;
    initContent = ''
      export EDITOR=nvim
      export VISUAL=nvim
    '';
  };
}
