{ config, lib, pkgs, inputs, ... }:
let
  pkgs-unstable = import inputs.nixpkgs-unstable {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{
 
  nixpkgs.overlays = [ (final: prev: {
    inherit (prev.lixPackageSets.stable)
      nixpkgs-review
      nix-eval-jobs
      nix-fast-build
      colmena;
  }) ];
  nix.package = pkgs.lixPackageSets.stable.lix;
  # virtualisation.docker.enable = true;
  # virtualisation.docker.rootless.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.nix-index-database.comma.enable = true;
  programs.nix-index.enable = true;
  programs.xwayland.enable = true;
  # services.flatpak.enable = true;
  programs.fish.enable = true;
  programs.java.enable = true;
  programs.nix-ld.enable = true;
  programs.localsend.enable = true;
  programs.seahorse.enable = true;
  virtualisation.docker.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.shinyu.enableGnomeKeyring = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          capslock = "backspace";
          "leftalt+rightalt" = "enter";
          "capslock+leftalt" = "esc";
          # leftshift = "overload(shift,esc)";
          # enter = "noop";
          # backspace = "noop";
          # left = "noop";
          # right = "noop";
          # up = "noop";
          # down = "noop";
          leftalt = "overload(alt,leftalt)";
        };
        alt = {
          capslock = "esc";
          h = "left";
          l = "right";
          k = "up";
          j = "down";
        };
      };
    };

  };
  environment.systemPackages = (with pkgs-unstable; [
    # yazi
    seanime
    # spicetify-cli
    # google-chrome
    protonplus
    pywalfox-native
    # equibop
    #amethyst-mod-manager
    anki-bin
    gajim
    halloy
    fluxer-bin
    stoat-desktop
    # (discord.override {
    #   # withOpenASAR = true;
    #   withEquicord = true;
    # })
    
  ]) ++ (with pkgs; [
    # inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.awww
    # (inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
    #   cargoBuildFlags = (old.cargoBuildFlags or [ ]) ++ [ "--features=jxl" ];
    # }))
    # inputs.helix.packages.${pkgs.stdenv.hostPlatform.system}.helix
    # inputs.qtengine.packages.${pkgs.stdenv.hostPlatform.system}.default
    # inputs.qtengine.packages.${pkgs.stdenv.hostPlatform.system}.default.qt5
    # inputs.meowim.packages.${pkgs.stdenv.hostPlatform.system}.default
    inotify-tools
    opencode
    gallery-dl
    sshfs
    dex
    uv
    librewolf
    nwg-look
    qt6Packages.qt6ct
    filezilla
    aria2
    # commet-chat
    mumble
    lf
    helix
    dysk
    # zed-editor-fhs
    chafa
    fooyin
    imv
    mpv
    # arrpc
    # sqlite
    # dbeaver-bin
    nixd
    vscode-langservers-extracted
    ente-auth
    # protonvpn-gui
    fzf
    feishin
    # hyprpicker
    onlyoffice-desktopeditors
    lua-language-server
    appimage-run
    # ntfs3g
    xdg-user-dirs
    python3
    grim
    slurp
    cliphist
    tree
    # wayfreeze
    # wayland-logout
    yt-dlp
    obsidian
    obs-studio
    xwayland-satellite
    playerctl
    ffmpeg
    wlsunset
    nwg-look
    darkly
    imagemagick
    krita
    matugen
    papirus-icon-theme
    ncdu
    wl-clipboard
    lact
    rustup
    gcc
    go
    handbrake
    btop
    adw-gtk3
    wf-recorder
    zip
    rar
    git
    foot
    # rofi
    # youtube-music
    tsukimi
    trashy

    # lxqt.pavucontrol-qt

    
    kdePackages.breeze
    kdePackages.breeze.qt5
    kdePackages.kimageformats
    # kdePackages.partitionmanager
    # kdePackages.dolphin
    kdePackages.okular
    kdePackages.ark
    # kdePackages.gwenview
    kdePackages.qtdeclarative
  ]);
}
