{
  config,
  lib,
  pkgs,
  ...
}: {
  # TODO : https://exegol.readthedocs.io/en/latest/getting-started/faq.html#how-to-install-exegol-on-an-external-drive
  imports = [
    ./hardware-configuration.nix
    ./customers/system.nix
    <home-manager/nixos>
  ];

  nixpkgs.config.allowUnfree = true;

  nix = {
    gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };
    settings = {
      experimental-features = ["nix-command" "flakes"];
      auto-optimise-store = true;
    };
  };

  networking = {
    hostName = "deepjump";
    hosts = {
      "192.168.1.242" = ["zion.tic.sh" "shynet.zion.tic.sh"];
    };
    networkmanager = {
      enable = true;
      # new random MAC on every connection activation (so at least each boot)
      wifi.macAddress = "random";
      ethernet.macAddress = "random";
      wifi.scanRandMacAddress = true;
    };
    useDHCP = lib.mkDefault true;
    extraHosts = ""; # instead use : sudo dnsmasq --server 1.1.1.1 -A /...domain.../...ip...
    firewall = {
      enable = true;
      allowedTCPPorts = [4444];
    };
  };

  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "fr";

  programs = {
    # wireshark.enable = true;
    fuse.userAllowOther = true;
    noisetorch.enable = true;
    ghidra.enable = true;
  };

  security.pam.services.swaylock = {};

  virtualisation = {
    podman.enable = true;
    docker.enable = true;
  };

  services = {
    mullvad-vpn.enable = true;
    xserver.videoDrivers = ["nvidia"];
    pulseaudio.enable = true;
    blueman.enable = true;
    pipewire.enable = true;
    sshd.enable = true;
    davfs2 = {
      enable = true;
      davUser = "tristan";
      davGroup = "users";
    };
    udev = {
      enable = true;
      packages = [pkgs.libsigrok];
    };
  };

  users = {
    users.tristan = {
      isNormalUser = true;
      # add to wireshark if needed
      extraGroups = ["wheel" "audio" "adbusers" "docker" "scanner" "vboxusers"];
    };
  };

  environment = {
    etc."qemu/bridge.conf".text = "allow all";
    # systemPackages = with pkgs; [wireshark];
  };

  home-manager.users.tristan = ./home.nix;

  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      hack-font
      nerd-fonts.symbols-only
      noto-fonts
      noto-fonts-color-emoji
    ];
  };

  system.stateVersion = "24.11"; # DO NOT MODIFY !
}
