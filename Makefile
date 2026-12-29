APP_ID := org.kde.yakuake.Devel
MANIFEST := .flatpak/$(APP_ID).json
BUILD_DIR := build-flatpak
REPO_DIR := flatpak-repo
BUNDLE := yakuake-devel.flatpak

.PHONY: help build flatpak-build flatpak-install flatpak-run flatpak-bundle flatpak-uninstall flatpak-purge

help:
	@echo "make build             Build Yakuake natively in build/"
	@echo "make flatpak-build     Build $(APP_ID)"
	@echo "make flatpak-install   Install or update the built $(APP_ID)"
	@echo "make flatpak-run       Run $(APP_ID)"
	@echo "make flatpak-bundle    Create $(BUNDLE)"
	@echo "make flatpak-uninstall Remove $(APP_ID), keeping its settings"
	@echo "make flatpak-purge     Remove $(APP_ID) and all its settings"

build:
	cmake --build build

flatpak-build:
	flatpak-builder --force-clean --user --install-deps-from=flathub --repo=$(REPO_DIR) $(BUILD_DIR) $(MANIFEST)

flatpak-install: flatpak-bundle
	flatpak install --user --or-update --bundle $(BUNDLE)

flatpak-run:
	flatpak run $(APP_ID)

flatpak-bundle:
	flatpak build-bundle $(REPO_DIR) $(BUNDLE) $(APP_ID) --runtime-repo=https://dl.flathub.org/repo/flathub.flatpakrepo

flatpak-uninstall:
	flatpak uninstall --user $(APP_ID)

flatpak-purge:
	flatpak uninstall --user --delete-data $(APP_ID)
