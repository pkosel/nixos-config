{ pkgs, ... }:

{
  imports = [
    ../../modules/home/browsers
    ../../modules/home/cli
    ../../modules/home/desktop
    ../../modules/home/editors
    ../../modules/home/obsidian.nix
    ../../modules/home/papra.nix
  ];

  home.packages = with pkgs; [
    # Command-line tools
    btop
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
    libreoffice
    markdown-anki-decks
    newsflash
    proton-pass
    riff-client
    signal-desktop
    todoist-electron
    # Zotero is omitted until its Firefox ESR dependency builds on 26.05 (nixpkgs#595119).
  ];

  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
