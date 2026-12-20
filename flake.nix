{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.05";
    nixpkgs-droid.url = "github:NixOS/nixpkgs/nixos-25.11";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    home-manager-droid.url = "github:nix-community/home-manager/release-25.11";
    home-manager-droid.inputs.nixpkgs.follows = "nixpkgs-droid";
    nix-on-droid.url = "github:nix-community/nix-on-droid/release-24.05";
    nix-on-droid.inputs.nixpkgs.follows = "nixpkgs-droid";
    nix-on-droid.inputs.home-manager.follows = "home-manager-droid";
    nixdeck.url = "github:kiranps/nixdeck";
    nixdeck.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = {
    nixpkgs,
    nixpkgs-stable,
    nixpkgs-droid,
    home-manager,
    nixdeck,
    nix-on-droid,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
    pkgs-stable = import nixpkgs-stable {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations = {
      thinkpad_e480 = nixpkgs.lib.nixosSystem rec {
        system = "x86_64-linux";
        specialArgs = {
          inherit pkgs-stable;
        };
        modules = [
          ./nixos/thinkpad_e480
          nixdeck.nixosModules.default
        ];
      };

      ideapad_gaming = nixpkgs.lib.nixosSystem rec {
        system = "x86_64-linux";
        specialArgs = {
          inherit pkgs-stable;
        };
        modules = [
          ./nixos/ideapad_gaming
          nixdeck.nixosModules.default
        ];
      };
    };

    homeConfigurations = {
      kiran = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {
          # Generic attrset of all local packages from pkgs/.
          # Load local packages with pkgs.callPackage.
          localPkgs = {};
        };
        modules = [./home/kiran];
      };
      makhang = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {
          localPkgs = {
            unikraft-cli = pkgs.callPackage ./pkgs/unikraft-cli {};
          };
        };
        modules = [
          ./home/makhang
        ];
      };
    };

    nixOnDroidConfigurations.nixondroid = nix-on-droid.lib.nixOnDroidConfiguration {
      pkgs = import nixpkgs-droid {
        system = "aarch64-linux";
        config.allowUnfree = true;
      };
      modules = [./nix-on-droid];
    };
  };
}
