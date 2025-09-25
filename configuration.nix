{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.plymouth.enable = true;
  boot.consoleLogLevel = 3;
  boot.initrd.verbose = false;
  boot.kernelParams = [
    "quiet"
    "splash"
    "boot.shell_on_fail"
    "udev.log_priority=3"
    "rd.systemd.show_status=auto"
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  networking.hostName = "nixos-josue"; # Define your hostname.

  networking.networkmanager.enable = true;
  networking.wireless.iwd.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
      };
    };
  };

  time.timeZone = "America/Mexico_City";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_MX.UTF-8";
    LC_IDENTIFICATION = "es_MX.UTF-8";
    LC_MEASUREMENT = "es_MX.UTF-8";
    LC_MONETARY = "es_MX.UTF-8";
    LC_NAME = "es_MX.UTF-8";
    LC_NUMERIC = "es_MX.UTF-8";
    LC_PAPER = "es_MX.UTF-8";
    LC_TELEPHONE = "es_MX.UTF-8";
    LC_TIME = "es_MX.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "colemak";
  };

  services.displayManager.gdm.enable = true;

  services.flatpak.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    '';
  };

  users.users.josue = {
    isNormalUser = true;
    description = "Josué Martell";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # WM
    fuzzel
    xwayland-satellite
    wl-clipboard
    waybar
    oreo-cursors-plus
    morewaita-icon-theme
    wleave
    bzmenu
    iwmenu
    swww
    swayosd
    gnome.gvfs
    swaynotificationcenter
    hyprlock
    hypridle

    # Terminal
    starship
    ghostty
    neovim
    nushell
    lazygit
    zoxide
    killall
    wiremix

    # Dev
    nodejs
    pnpm
    php
    php84Packages.composer
    nil
    nixd

    # Apps
    nautilus
    jetbrains-toolbox
    zed-editor
    file-roller
    loupe
    gnome-calendar
  ];

  programs.niri.enable = true;

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep 3";
    flake = "/home/josue/nixos-config";
  };

  programs.nix-ld.enable = true;

  fonts.packages = with pkgs; [
    monaspace
    nerd-fonts.symbols-only
    inter
  ];
  fonts.fontDir.enable = true;

  security.pam.services.hyprlock = { };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  system.stateVersion = "25.05";
}
