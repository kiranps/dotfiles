.PHONY: help list-system-gen list-home-gens delete-home-gens delete-system-gen delete-garbage optimise-store build-system build-home build-boot

FLAKE := $(CURDIR)
HOST_NAME = $(shell hostname -s)
SYSTEM_CONFIG = $(shell nix eval --impure --raw --expr 'let configs = (builtins.getFlake (toString ./.)).nixosConfigurations; names = builtins.attrNames configs; matches = builtins.filter (name: (builtins.getAttr name configs).config.networking.hostName == "$(HOST_NAME)") names; in if builtins.length matches == 1 then builtins.head matches else throw "No unique NixOS configuration for host $(HOST_NAME)"')
HOME_CONFIG = $(shell id -un)

help:
	@printf '%-28s %s\n' \
	  'make help' 'Show available commands' \
	  'make list-system-gen' 'List NixOS system generations' \
	  'make list-home-gens' 'List Home Manager generations' \
	  'make delete-home-gens' 'Expire Home Manager generations' \
	  'make delete-system-gen' 'Wipe NixOS system profile history' \
	  'make delete-garbage' 'Delete old generations and collect garbage' \
	  'make optimise-store' 'Deduplicate files in the Nix store' \
	  'make build-system' 'Switch to the detected NixOS host configuration' \
	  'make build-home' 'Switch to the current user Home Manager configuration' \
	  'make build-boot' 'Build the detected NixOS host for the next boot'

list-system-gen:
	sudo nixos-rebuild list-generations

list-home-gens:
	home-manager generations

delete-home-gens:
	home-manager expire-generations now

delete-system-gen:
	sudo nix profile wipe-history --profile /nix/var/nix/profiles/system

delete-garbage:
	sudo nix-collect-garbage -d

optimise-store:
	sudo nix store optimise

build-system:
	sudo nixos-rebuild switch --flake $(FLAKE)#$(SYSTEM_CONFIG)

build-home:
	home-manager switch --flake $(FLAKE)#$(HOME_CONFIG)

build-boot:
	sudo nixos-rebuild boot --flake $(FLAKE)#$(SYSTEM_CONFIG)
