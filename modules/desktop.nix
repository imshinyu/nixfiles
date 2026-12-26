{ config, lib, pkgs, inputs, ... }:
{
  disabledModules = [
    # "services/x11/desktop-managers/budgie.nix"
    # "services/desktop-managers/plasma6.nix"
  ];
  imports = [
  # "${inputs.nixpkgs-unstable}/nixos/modules/services/desktop-managers/budgie.nix"
  # "${inputs.nixpkgs-unstable}/nixos/modules/services/desktop-managers/cosmic.nix"
  # "${inputs.nixpkgs-unstable}/nixos/modules/programs/wayland/noctalia.nix"
    # "${inputs.nixpkgs-unstable}/nixos/modules/services/desktop-managers/plasma6.nix"
  ];
  # programs.niri.enable = true;
  programs.doors.enable = true;
  programs.noctalia.enable = true;
  programs.luciole.enable = true;
  services.gvfs.enable = true;
  # programs.umbriel.enable = true;
  programs.labwc.enable = true;
  # programs.hyprland.enable = true;
  # programs.mango.enable = true;
  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
    extraSessionCommands =
    ''
    export XDG_SESSION_DESKTOP=sway
    export XDG_CURRENT_DESKTOP=sway
    export ELECTRON_OZONE_PLATFORM_HINT=auto
    export GDK_BACKEND=wayland
    export SDL_VIDEODRIVER=wayland,x11
    export QT_QPA_PLATFORM=wayland
    export QT_QPA_PLATFORMTHEME=qt6ct
    export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
    export GTK_USE_PORTAL=1
    '';
  };
  
  environment.pathsToLink = [ "/share/wayland-sessions" "/share/xsessions" ];

  environment.systemPackages = with pkgs; [
    quickshell
    kdePackages.krohnkite
    kdePackages.karousel
  ];
  # services.desktopManager.budgie.enable = true;
  # environment.budgie.excludePackages = with pkgs; [
  #   mate-terminal
  # ];
  # services.xserver.enable = true;
  # services.xserver.displayManager.startx.enable = true;
  # services.xserver.displayManager.startx.generateScript = true;
  # services.xserver.desktopManager.xfce.enable = true;
  # # services.xserver.desktopManager.budgie.enable = true;
  # services.xserver.desktopManager.xfce.enableWaylandSession = true;
  # services.xserver.desktopManager.xfce.waylandSessionCompositor = "wayfire";
  # services.xserver.desktopManager.cinnamon.enable = true;
  # environment.cinnamon.excludePackages = with pkgs; [
  #   blueman
  # ];

  # services.desktopManager.cosmic.enable = true;
  # services.desktopManager.cosmic.showExcludedPkgsWarning = false;
  # environment.cosmic.excludePackages = with pkgs; [
  #   cosmic-edit
  #   cosmic-bg
  #   cosmic-files
  #   cosmic-term
  #   cosmic-player
  #   cosmic-reader
  #   cosmic-store
  #   cosmic-initial-setup
  # ];

  # services.displayManager.sessionPackages = [ 
  #   pkgs.lxqt.lxqt-wayland-session 
  # ];
  # services.xserver.desktopManager.lxqt.enable = true;
  # environment.lxqt.excludePackages = with pkgs; [
  #   lxqt.qterminal
  # ];

  # services.desktopManager.plasma6.enable = true;
  # environment.plasma6.excludePackages = with pkgs.kdePackages; [
  #   plasma-browser-integration
  #   kwallet
  #   kwalletmanager
  #   kwallet-pam
  #   konsole
  #   kate
  # ];
}
