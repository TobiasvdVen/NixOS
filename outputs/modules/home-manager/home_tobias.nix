{
  pkgs,
  unstable,
  d_nvim,
  d_passivate,
}: {
  home = {
    stateVersion = "25.11";

    username = "tobias";
    homeDirectory = "/home/tobias";

    packages = [
      pkgs.zed-editor
      unstable.discord
      pkgs.signal-desktop
      pkgs.obsidian
      pkgs.keymapp
      pkgs.wezterm
      pkgs.qalculate-qt

      # Linux-compatible way to launch battle.net
      unstable.faugus-launcher

      pkgs.kdePackages.dolphin
      pkgs.kdePackages.kio-extras
      pkgs.kdePackages.kio
      pkgs.kdePackages.kio-fuse
      pkgs.libmtp

      d_passivate
      d_nvim
    ];
  };

  programs = {
    firefox = {
      enable = true;
      configPath = ".mozilla/firefox";
    };

    fish.enable = true;
    ghostty = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        theme = "Abernathy";
        background-opacity = "0.95";
        command = "fish";
      };
    };
  };
}
