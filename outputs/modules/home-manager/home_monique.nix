pkgs: {
  home = {
    stateVersion = "25.11";

    username = "monique";
    homeDirectory = "/home/monique";

    packages = [
      pkgs.discord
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
