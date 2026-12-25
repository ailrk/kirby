{
  description = "Kirby Home Manager Config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixgl = {
      url = "github:guibou/nixGL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixon = {
      url = "github:ailrk/nixon";
    };

    raddbg = {
      url = "github:MithicSpirit/nixpkgs/raddbg";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zerostack = {
      url = "github:gi-dellav/zerostack";
      flake = false;
    };

    gyt = {
      url = "github:ailrk/gyt";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lopan = {
      url = "git+ssh://git@github.com/ailrk/lopan";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    heappopotamus = {
      url = "git+ssh://git@github.com/ailrk/heappopotamus";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, sops-nix, ... }@inputs: {
    homeConfigurations = {
      "fatmonad" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages."x86_64-linux";
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ./machine/linux_x86_fatmonad.nix
          sops-nix.homeManagerModules.sops
          {
            kirby.home.linux_x86.fatmonad = {
              enable = true;
              colorMode = "dark";
            };
          }
        ];
      };

      "ailrk" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages."aarch64-linux";
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ./machine/linux_m1_ailrk.nix
          sops-nix.homeManagerModules.sops
          {
            kirby.home.linux_m1.ailrk = {
              enable = true;
              colorMode = "dark";
            };
          }
        ];
      };
    };
  };
}
