{
  nix.settings = {
    substituters = [
      "https://omikuji.cachix.org"
      "https://noctalia.cachix.org"
    ];
    trusted-substituters = [
      "https://omikuji.cachix.org"
      "https://noctalia.cachix.org"
    ];
    trusted-public-keys = [
      "omikuji.cachix.org-1:dS6sbpMxarHWIIk3y0R7KXz3eVHUg1lo/y3gMbv4JhM="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
}
