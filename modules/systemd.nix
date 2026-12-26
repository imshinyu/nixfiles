{ config, pkgs, inputs, ... }:
{
  # systemd.services.flatpak-repo = {
  #   wantedBy = [ "multi-user.target" ];
  #   path = [ pkgs.flatpak ];
  #   script = ''
  #     flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  #   '';
  # };
  # systemd.user.units."app-org.fcitx.Fcitx5@autostart.service".enable = false;
  # systemd.user.services.plasma-xdg-desktop-portal-kde = {
  #   serviceConfig = {
  #     Environment = "QT_QPA_PLATFORMTHEME=qtengine";
  #   };
  # };
  # systemd.services.drbd = {
  #   path = with pkgs; [ drbd coreutils util-linux systemd ];
  #   serviceConfig = {
  #     Type = "oneshot";
  #     Restart = "on-failure";
  #     RemainAfterExit = "true";
  #   };
  # };
  systemd.user.services.convertjxl = {
    description = "convert images to jxl";
    wantedBy = [ "default.target" ];
    serviceConfig = {
      Type = "simple";
      Restart = "always";
      RestartSec = "2s";
      ExecStart = "/home/shinyu/.local/bin/convert-jxl";
    };
  };
  systemd.services.lact = {
    description = "AMDGPU Control Daemon";
    after = ["multi-user.target"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      ExecStart = "${pkgs.lact}/bin/lact daemon";
    };
    enable = true;
  };
}
