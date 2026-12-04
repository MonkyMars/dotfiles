{ config, pkgs, inputs, ... }:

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

    # Gaming packages
    heroic
    prismlauncher
    mangohud
    gamescope
    protonup-qt
    umu-launcher

    # File opener
    mpv
    feh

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

    # Coding apps
    onlyoffice-desktopeditors
    jetbrains.idea
    wayscriber

    # Video and Downloads
    moonlight-qt
    obs-studio
    transmission_4-gtk

    # 3D printer
    bambu-studio

    # Apps
    inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.spotifast.packages.${pkgs.stdenv.hostPlatform.system}.default
    vesktop
  ];

  home.file."nas".source =
    config.lib.file.mkOutOfStoreSymlink "/mnt/nas/monky";

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    package = pkgs.atuin;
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
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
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

  home.file = {
    ".config/atuin".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/atuin";

    ".config/espanso".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/espanso";

    ".config/fastfetch".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/fastfetch";

    ".config/kitty".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/kitty";

    ".config/foot".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/foot";

    ".config/niri".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/niri";

    ".config/noctalia".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/noctalia";

    ".config/starship.toml".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/starship.toml";

    ".config/zed".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/general/zed";
  };

  home.stateVersion = "26.05";
}
