{ lib, config, pkgs, inputs, ... }:
{
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-umbriel
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
      xdg-desktop-portal-termfilechooser
    ];
  };
  xdg.portal.config = {
    # common = {
    #   default = [
    #     "gtk"
    #   ];
    #   "org.freedesktop.impl.portal.FileChooser" = [
    #     "termfilechooser"
    #   ];
    # };
    sway = {
      default =  lib.mkForce [
        "umbriel;gtk"
      ];
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
      ];
    };
  #   umbriel = {
  #     default = [
  #       "umbriel;gtk"
  #     ];
  #     "org.freedesktop.impl.portal.FileChooser" = [
  #       "termfilechooser"
  #     ];
  #   };
  #   mango = {
  #     default = [
  #       "wlr;gtk"
  #     ];
  #     "org.freedesktop.impl.portal.FileChooser" = [
  #       "termfilechooser"
  #     ];
  #   };
  #   niri = {
  #     default = [
  #       "wlr;gtk"
  #     ];
  #     "org.freedesktop.impl.portal.FileChooser" = [
  #       "termfilechooser"
  #     ];
  #   };
  };
}
