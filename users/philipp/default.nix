{ pkgs, ... }:

{
  imports = [
    ../../modules/home/browsers
    ../../modules/home/cli
    ../../modules/home/desktop
    ../../modules/home/editors
    ../../modules/home/libreoffice.nix
    ../../modules/home/obsidian.nix
    ../../modules/home/papra.nix
  ];

  home.packages = with pkgs; [
    # Command-line tools
    btop
    cook-cli
    fd
    gh
    jq
    mdcat
    nvd
    openspec
    sd
    unzip
    wl-clipboard
    zip

    # Applications
    anki
    bitwarden-desktop
    calibre
    dconf-editor
    foliate
    gnome-tweaks
    markdown-anki-decks
    newsflash
    proton-pass
    riff-client
    signal-desktop
    todoist-electron
    # Re-add Zotero once nixpkgs packages it with a supported Firefox ESR.
    # Its ESR 140 dependency is end-of-life: https://github.com/NixOS/nixpkgs/issues/599774
  ];

  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
