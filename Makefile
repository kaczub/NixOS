.PHONY: update update-flake test linux-build clean check check-all fmt noctalia-export mac mac-build mac-rollback

NIXOS_HOST ?= thinkpad
MAC_HOST ?= mac-mini
DARWIN_NIX ?= /nix/var/nix/profiles/default/bin/nix

# Zgodność wstecz: make update HOST=...
HOST ?= $(NIXOS_HOST)

update:
	sudo nixos-rebuild switch --flake .#$(HOST)

test:
	sudo nixos-rebuild test --flake .#$(HOST)

linux-build:
	nixos-rebuild build --flake .#$(HOST)

update-flake:
	nix flake update

clean:
	nix-collect-garbage

check:
	nix flake check --no-build

check-all:
	nix flake check --no-build --all-systems

fmt:
	nix fmt .

noctalia-export:
	./scripts/noctalia-export.sh

# macOS / nix-darwin
mac:
	sudo "$(DARWIN_NIX)" run --no-update-lock-file .#darwin-rebuild -- switch --no-update-lock-file --flake .#$(MAC_HOST)

mac-build:
	"$(DARWIN_NIX)" run --no-update-lock-file .#darwin-rebuild -- build --no-update-lock-file --flake .#$(MAC_HOST)

mac-rollback:
	sudo /run/current-system/sw/bin/darwin-rebuild --rollback
