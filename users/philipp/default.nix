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
    zotero
  ];

  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
