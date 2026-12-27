{ config, lib, pkgs, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  link = config.lib.file.mkOutOfStoreSymlink;
  dotfiles = "${config.home.homeDirectory}/dotfiles/general";
in
{
  imports = [
    ./apps/fish.nix
    ./apps/gh.nix
  ];

  home.username = "monky";
  home.homeDirectory = "/home/monky";

  home.packages = with pkgs; [
    # System
    zed-editor
    kitty
    alacritty
    eza
    fastfetch
    gtk3
    btop
    file
    ncdu
    dysk
    fzf
    fd
    unzip
    wl-clipboard

    # Gaming packages
    heroic
    prismlauncher
    mangohud
    gamescope
    protonup-qt
    umu-launcher

    # File opener
    mpv
    imv

    # Music
    gelly

    # Coding
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    arduino-ide
    gh
    python313
    go
    gopls
    bun
    nixd
    docker-compose

    # Coding apps
    kdePackages.kate
    onlyoffice-desktopeditors
    jetbrains.idea
    wayscriber

    # Video and Downloads
    moonlight-qt
    obs-studio
    transmission_4-gtk

    # Apps
    inputs.serein.packages.${system}.default
    inputs.spotifast.packages.${system}.default
    discord # to be sure at least something works :)
  ];

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.hermes-agent = {
    enable = true;
    desktop.enable = true;
  };

  programs.zapfast.enable = true;
  programs.helium.enable = true;
  programs.noctalia.enable = true;
  programs.luciole.enable = true;
  programs.starship.enable = true;

  programs.imv = {
      enable = true;
      settings.binds = {
        "<Escape>" = "quit";
      };
    };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Levi Noppers";
      email = "levinoppers@proton.me";
    };
  };

  programs.foot = {
    enable = true;
    server.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${system}.default
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gnome" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      "org.freedesktop.impl.portal.Access" = [ "gtk" ];
      "org.freedesktop.impl.portal.Notification" = [ "gtk" ];
    };
  };

  home.file."nas".source = link "/mnt/nas/monky";

  # Live-editable configs: ~/.config/<name> -> ~/dotfiles/general/<name>
  xdg.configFile = lib.genAttrs [
    "atuin"
    "espanso"
    "fastfetch"
    "foot"
    "kitty"
    "niri"
    "noctalia"
    "starship.toml"
    "zed"
  ] (name: { source = link "${dotfiles}/${name}"; });

  home.stateVersion = "26.05";
}
