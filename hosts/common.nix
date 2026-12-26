{config, lib, pkgs, inputs, ...}:
{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [ ];
    trusted-public-keys = [ ];
  };
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 2d";
  };

  services.power-profiles-daemon.enable = true;
  powerManagement.cpuFreqGovernor = "performance";
  networking.networkmanager.enable = true;
  services.gvfs.enable = true;
  services.openssh.enable = true;
  # environment.shells = with pkgs;[
  #   fish
  # ];
  security.polkit.enable = true;
  security.sudo.wheelNeedsPassword = false;

  boot.loader.limine.enable = true;
  boot.loader.limine.maxGenerations = 3;
  boot.loader.limine.enableEditor = true;
  boot.loader.limine.extraEntries = ''
  /Windows 10
    protocol: efi
    path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
  '';
  # boot.loader.systemd-boot.consoleMode = "max";
  # boot.loader.systemd-boot.configurationLimit = 3;
  boot.loader.timeout = 3;
  boot.plymouth.enable = true;
  boot.kernelParams = [ "quiet" "splash" "udev.log_level=0" ];
  boot.blacklistedKernelModules = [ "pcspkr" ];
  boot.consoleLogLevel = 0;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  time.timeZone = "Africa/Algiers";
  i18n.defaultLocale = "en_US.UTF-8";
  # i18n.inputMethod = {
  #   enable = true;
  #   type = "fcitx5";
  #   fcitx5 = {
  #     waylandFrontend = true;
  #     ignoreUserConfig = true;    # Use settings below, ignore user config
  #     addons = with pkgs; [
  #       fcitx5-chewing    # Chewing (Traditional Chinese)
  #       fcitx5-mozc       # Japanese input method
  #     ];
  #     quickPhrase = {
  #       ":sob:" = "T-T";
  #     };
  #     settings = {
  #       inputMethod = {
  #         "Groups/0" = {
  #           Name = "Default";
  #           "Default Layout" = "us";
  #           DefaultIM = "keyboard-us";
  #         };
  #         "Groups/0/Items/0".Name = "keyboard-us";
  #         "Groups/0/Items/1".Name = "chewing";
  #         "Groups/0/Items/2".Name = "mozc";
  #       };
  #     };
  #   };
  # };
  services.xserver.xkb = {
    layout = "us,ara";
    options = "grp:lalt_shift_toggle,caps:escape";
    variant = "";
  };

  services.printing.enable = true;
  services.printing.drivers = [
    pkgs.gutenprint
  ];
}
