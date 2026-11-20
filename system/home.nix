{
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./config/batterie_alert
    ./config/neovim
    ./config/secrets
    ./config/pandoc
    ./config/gui
    ./config/claude-profiles.nix
    ./customers/home.nix
  ];

  nix.settings.experimental-features = ["nix-command" "flakes"];

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [xdg-desktop-portal-wlr];
    config.common.default = "*";
  };

  programs = {
    home-manager.enable = true;
    nix-index.enable = true;
    bash = import ./config/bash.nix {inherit pkgs;};
    git = import ./config/git.nix;
    irssi = import ./config/irssi.nix;
    yazi = {
      enable = true;
      shellWrapperName = "y";
    };
    thunderbird = {
      enable = true;
      settings = {
        #        show_receipts = true;
        #        notifications = true;
        #        bell = true;
        #        colored_messages = false;
        #        default_keybindings = true;
        user = {
          name = "0b11stan";
          email = "tristan@kharos.fr";
        };
      };
    };
    gurk-rs = {
      enable = true;
      settings = {
        # signal_db_path = "/home/tristan/.local/share/gurk/signal-db";
        #        first_name_only = false;
        #        show_receipts = true;
        #        notifications = true;
        #        bell = true;
        #        colored_messages = false;
        #        default_keybindings = true;
        user = {
          name = "0b11stan";
          phone_number = "+33681675337";
        };
        keybindings = {};
      };
    };
    fzf.enable = true;
  };

  home = {
    username = "tristan";
    homeDirectory = "/home/tristan";
    keyboard.layout = "fr";
    sessionVariables = {
      # for ghidra (and other java apps to work)
      _JAVA_AWT_WM_NONREPARENTING = 1;
      EDITOR = "nvim";
      WLR_NO_HARDWARE_CURSORS = 1;
      BROWSER = "link-router";
    };
    shellAliases = import ./config/aliases.nix;
    packages = import ./config/packages.nix {inherit pkgs;};
  };

  nixpkgs = {
    overlays = [(import ./pkgs)];
    config.packageOverrides = pkgs: {
      nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/main.tar.gz") {
        inherit pkgs;
      };
    };

    config = {
      allowBroken = true;
      allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) [
          "copilot-language-server"
          "discord"
          "discord-unwrapped"
          "drawio"
          "minecraft-launcher"
          "obsidian"
          "copilot.vim"
          "firefox-esr-140-bin-unwrapped"
          # "exegol"
          "copilot-language-server"
          "claude-code"
        ];

      permittedInsecurePackages = [
        "nix-2.15.3"
        "electron-25.9.0"
        "firefox-esr-140-bin-unwrapped-140.17.0esr"
        "qutebrowser-3.7.0"
      ];
    };
  };

  services.mpris-proxy.enable = true; # for bluetooth headset buttons features
  services.ssh-agent.enable = true; # keys are added on first use (addKeysToAgent)

  home.stateVersion = "22.05"; # DO NOT MODIFY
}
