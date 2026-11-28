{inputs, pkgs, config, ...}:
let
  unipicker = pkgs.callPackage ../packages/unipicker/package.nix {
    fuzzel = config.wrappers.fuzzel.wrapper;
  };
  scrap = pkgs.callPackage ../packages/scrap/package.nix {
    fuzzel = config.wrappers.fuzzel.wrapper;
  };
in
{
  imports = [
    (inputs.wrappers.lib.getInstallModule { name = "wrapped-git"; value = inputs.wrappers.lib.wrapperModules.git; })
    (inputs.wrappers.lib.getInstallModule { name = "opencode"; value = inputs.wrappers.lib.wrapperModules.opencode; })
    (inputs.wrappers.lib.getInstallModule { name = "fuzzel"; value = inputs.wrappers.lib.wrapperModules.fuzzel; })
    (inputs.wrappers.lib.getInstallModule { name = "kitty"; value = inputs.wrappers.lib.wrapperModules.kitty; })
    (inputs.wrappers.lib.getInstallModule { name = "helix"; value = inputs.wrappers.lib.wrapperModules.helix; })
    (inputs.wrappers.lib.getInstallModule { name = "nushell"; value = inputs.wrappers.lib.wrapperModules.nushell; })
    (inputs.wrappers.lib.getInstallModule { name = "fastfetch"; value = inputs.wrappers.lib.wrapperModules.fastfetch; })
  ];

  wrappers = {
    wrapped-git = {
      enable = true;
      configFile.path = ./configs/git.ini;
    };
    opencode.enable = true;
    fuzzel = {
      enable = true;
      settings = {
        colors = {
          border = "00000000";
          background = "222223ff";
          selection = "00ffff44";
          selection-text = "00ffffff";
          text = "00cc88ff";
        };
        border = {
          radius = 0;
        };
      };
    };
    kitty = {
      enable = true;
      font = {
        name = "Hack Nerd Font";
        size = 9;
      };
      settings = {
        cursor_shape = "block";
        cursor_trail = 1;
        cursor_trail_start_threshold = 0;
        scrollback_lines = 500000;
        remember_window_size = "no";
        initial_window_width = "128c";
        initial_window_height = "40c";
        tab_bar_edge = "top";
        tab_bar_style = "powerline";
        tab_bar_min_tabs = 1;
        # tab_activity_symbol = "⌬";
        shell = "/run/current-system/sw/bin/nu -e /run/current-system/sw/bin/fastfetch";
        editor = "/run/current-system/sw/bin/hx";
        allow_remote_control = "yes";
      };
      themeFile = "Carbonfox";
      extraConfig = pkgs.lib.concatStringsSep "\n" [
        "modify_font cell_height 2px"
      ];
    };
    helix = {
      enable = true;
      settings = {
        theme = "carbonfox";
      };
    };
    nushell = {
      enable = true;
      "config.nu".path = ./configs/config.nu;
    };
    fastfetch = {
      enable = true;
      settings = builtins.fromJSON (builtins.readFile ./configs/fastfetch.jsonc);
    };
  };

  programs = {
    labwc = {
      package = inputs.wrappers.lib.wrapPackage (
          { ... }: {
            inherit pkgs;

            package = pkgs.labwc;

            flags = {
              "-C" = "${./configs/labwc}";
            };
          });
      enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    gtk3
    unipicker
    inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.luattyss
    scrap
    mako
    libnotify
    wev
    wayland-utils
    wl-clipboard
    wayland-scanner
    # (inputs.wrappers.lib.wrapPackage (
    #   { ... }: {
    #     inherit pkgs;
    #     package = pkgs.fastfetch;
    #     flags = {
    #       "-c" = "${./configs/fastfetch.jsonc}";
    #     };
    #   }
    # ))
  ];

  fonts.packages = with pkgs; [ nerd-fonts.hack ];
}
