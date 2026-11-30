{
  pkgs,
  inputs,
  ...
}: {
  home = {
    stateVersion = "25.11";

    username = "monique";
    homeDirectory = "/home/monique";

    packages = [
      pkgs.discord
      pkgs.signal-desktop
      pkgs.obsidian

      inputs.gitfourchette.packages.${pkgs.system}.default
    ];
  };

  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
  };
}
