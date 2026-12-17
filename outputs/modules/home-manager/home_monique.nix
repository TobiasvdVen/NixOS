{
  pkgs,
  unstable,
}: {
  home = {
    stateVersion = "25.11";

    username = "monique";
    homeDirectory = "/home/monique";

    packages = [
      unstable.discord
      pkgs.signal-desktop
      pkgs.obsidian
      pkgs.krita
      pkgs.libreoffice
    ];
  };

  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
  };
}
