{
  description = "My super duper awesome flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    # awww = {
    #   url = "git+https://codeberg.org/LGFae/awww";    
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    nixcord.url = "github:4evy/nixcord";
    luciole.url = "github:noctalia-dev/luciole";
    nix-index.url = "github:nix-community/nix-index-database";
    omikuji.url = "github:omikuji-launcher/omikuji";
    doors = {
      url = "git+https://dawn.wine/CreeperFace/doors";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hjem-impure = {
      url = "github:Rexcrazy804/hjem-impure";
      # these are only required for internal tests,
      # hence you can set em to nothing
      inputs.nixpkgs.follows = "";
      inputs.hjem.follows = "";
    };
    # meowim = {
    #   url = "path:/home/shinyu/Projects/meowim";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    # millennium = {
    #   url = "path:/home/shinyu/nixfiles/programs/millennium";
    #   inputs.nixpkgs.follows = "nixpkgs-unstable";
    # };
    # qtengine = {
    #   url = "github:kossLAN/qtengine";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };  
  outputs = { self, nixpkgs, ... }@inputs:
        let
      inherit (inputs.nixpkgs.lib.fileset) toList fileFilter;
      import-tree =
        path:
        toList (fileFilter (file: file.hasExt "nix" && !(inputs.nixpkgs.lib.hasPrefix "_" file.name)) path);
    in
   {
      nixosConfigurations = {
	    sapphire = nixpkgs.lib.nixosSystem {
	      specialArgs = {
	        inherit inputs;
	      };
	      modules = 
	        (import-tree ./modules)
	       ++ (import-tree ./hosts/sapphire)
	       ++ [
	        # inputs.qtengine.nixosModules.default
	        # inputs.mango.nixosModules.mango
	        inputs.doors.nixosModules.doors
        inputs.luciole.nixosModules.default
	        inputs.hjem.nixosModules.default
	        inputs.nix-index.nixosModules.default
	        ./hosts/common.nix
          ./users/shinyu/default.nix
          # ./users/yumi/default.nix
          # ./users/biscuit/default.nix
          # ./users/family/default.nix
	      ];
	    };
	  };
	};
}
