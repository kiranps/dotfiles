{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.05";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nix-on-droid.url = "github:nix-community/nix-on-droid/release-24.05";
    nix-on-droid.inputs.nixpkgs.follows = "nixpkgs";
    unikraft-cli.url = "path:./pkgs/unikraft-cli";
    unikraft-cli.inputs.nixpkgs.follows = "nixpkgs";
    gogcli.url = "path:./pkgs/gogcli";
    gogcli.inputs.nixpkgs.follows = "nixpkgs";
    nixdeck.url = "github:kiranps/nixdeck";
    nixdeck.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = {
    nixpkgs,
    nixpkgs-stable,
    home-manager,
    unikraft-cli,
    gogcli,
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
          # Add new pkgs/ flakes as inputs above and list them here.
          localPkgs = {
            gogcli = gogcli.packages.${system}.default;
          };
        };
        modules = [./home/kiran];
      };
      makhang = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {
          localPkgs = {
            unikraft-cli = unikraft-cli.packages.${system}.default;
            gogcli = gogcli.packages.${system}.default;
          };
        };
        modules = [
          ./home/makhang
        ];
      };
    };

    nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
      pkgs = import nixpkgs {
        system = "aarch64-linux";
        config.allowUnfree = true;
      };
      modules = [./nix-on-droid];
    };
  };
}
