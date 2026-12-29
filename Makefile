.DEFAULT_GOAL := menu

.PHONY: config doctor generations size changes menu help diff update test linux-build noctalia-export mac mac-build mac-rollback update-flake check check-all fmt clean

NIXOS_HOST ?= thinkpad
MAC_HOST ?= mac-mini
DARWIN_NIX ?= /nix/var/nix/profiles/default/bin/nix

# Zgodność ze starszym wywołaniem `make update HOST=...`.
HOST ?= $(NIXOS_HOST)

ifeq ($(shell uname -s),Darwin)
BUILD_TARGET := mac-build
MENU_HOST := $(MAC_HOST)
else
BUILD_TARGET := linux-build
MENU_HOST := $(HOST)
endif

menu help:
	@bash scripts/menu.sh "$@" "$(MENU_HOST)" "$(MAKE)"

config:
	@bash scripts/config.sh

doctor:
	@bash scripts/doctor.sh "$(MENU_HOST)"

generations:
	@for link in /nix/var/nix/profiles/system-*-link; do \
		[ -L "$$link" ] || continue; \
		num=$${link##*/system-}; store=$$(readlink "$$link"); active=""; \
		if [ "$$link" -ef /run/current-system ]; then active=" ← aktywna"; fi; \
		printf "%5s  %s%s\n" "$${num%-link}" "$${store#*/nix/store/*-}" "$$active"; \
	done | sort -nr

size:
	@nix path-info -Sh /run/current-system

changes:
	@git status --short
	@git diff --stat HEAD

diff: $(BUILD_TARGET)
	@PATH="$$PATH:$(CURDIR)/result/etc/profiles/per-user/$$(id -un)/bin" nvd diff /run/current-system ./result

# NixOS
update:
	sudo nixos-rebuild switch --flake .#$(HOST)

test:
	sudo nixos-rebuild test --flake .#$(HOST)

linux-build:
	nixos-rebuild build --flake .#$(HOST)

noctalia-export:
	./scripts/noctalia-export.sh

# macOS
mac:
	sudo "$(DARWIN_NIX)" run --no-update-lock-file .#darwin-rebuild -- switch --no-update-lock-file --flake .#$(MAC_HOST)

mac-build:
	@if command -v nom >/dev/null; then \
		PATH="$(dir $(DARWIN_NIX)):$$PATH" nom build --no-update-lock-file .#darwinConfigurations.$(MAC_HOST).system; \
	else \
		"$(DARWIN_NIX)" build --no-update-lock-file .#darwinConfigurations.$(MAC_HOST).system; \
	fi

mac-rollback:
	sudo /run/current-system/sw/bin/darwin-rebuild --rollback

# Utrzymanie repozytorium i Nixa
update-flake:
	nix flake update

check:
	nix flake check --no-build

check-all:
	nix flake check --no-build --all-systems

fmt:
	nix fmt .

clean:
	nix-collect-garbage
