{ ... }:

{
  programs.obsidian = {
    enable = true;
    vaults.Vault = {
      enable = true;
      target = "Documents/Vault";
    };
  };
}
