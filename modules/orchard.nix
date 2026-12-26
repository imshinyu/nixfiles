{ pkgs, ... }:
{
  # NixOS keeps /etc/udev/rules.d in the read-only Nix store, so `orchard setup usb`
  # (run by `orchard install`) cannot write its udev rule itself.
  # Install the same rule declaratively so `orchard doctor` sees USB access as ready.
  services.udev.packages = [
    (pkgs.writeTextDir "etc/udev/rules.d/60-orchard-installer.rules"
      (builtins.readFile ./orchard/60-orchard-installer.rules))
  ];
}
