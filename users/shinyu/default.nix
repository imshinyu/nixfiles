{ config, lib, pkgs, inputs, ...}:
let
  dots = "${../../dots}";
in
{
  users.users.shinyu = {
    isNormalUser = true;
    description = "shinyu";
    shell = pkgs.fish;
    extraGroups = [ "wheel" "users" "kvm" "libvirtd" "docker"];
  };
  hjem.extraModules = [
  inputs.nixcord.hjemModules.nixcord
  inputs.hjem-impure.hjemModules.default
  ];
  hjem.users.shinyu = {
    user = "shinyu";
    directory = "/home/shinyu";
    programs = {
      nixcord = {
        enable = true;
        discord.phoenix.enable = true;
        discord.phoenix.clientMod = "sunbird";
        config.plugins.sunbird = {
          blur-nsfw.enable = true;
          fakenitro.enable = true;
          desktop-themes.enable = true;
          game-activity-toggle.enable = true;
          native-titlebar.enable = true;
          no-ads.enable = true;
          no-blocked-messages.enable = true;
          no-telemetry.enable = true;
          read-all.enable = true;
          silent-message-toggle.enable = true;
        };
      };
    };
  #   impure = {
  #     enable = true;
  #     dotsDir = "${dots}";
  #     dotsDirImpure = "/home/shinyu/nixfiles/dots";
  #   };
  #   xdg.config.files = {
  #     "fastfetch".source = dots + "/fastfetch";
  #     "fish".source = dots + "/fish";
  #     "foot".source = dots + "/foot";
  #     "gtk-3.0".source = dots + "/gtk-3.0";
  #     "gtk-4.0".source = dots + "/gtk-4.0";
  #     "helix".source = dots + "/helix";
  #     "mako".source = dots + "/mako";
  #     "mango".source = dots + "/mango";
  #     "matugen".source = dots + "/matugen";
  #     "niri".source = dots + "/niri";
  #     "qtengine".source = dots + "/qtengine";
  #     "quickshell".source = dots + "/quickshell";
  #     "rofi".source = dots + "/rofi";
  #     "yazi".source = dots + "/yazi";
  #     "swaync".source = dots + "/swaync";
  #   };
  };
}
