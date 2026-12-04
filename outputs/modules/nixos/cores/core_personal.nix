{
  pkgs,
  d_nixos_tools,
  ...
}: let
  core-system = import ./../cores/core_system.nix pkgs;
  core-home-manager = import ./../cores/core_home_manager.nix;

  audio = import ./../features/audio.nix;

  programs = {
    steam.enable = true;
    gamemode.enable = true;
    firefox.enable = true;
  };

  environment = {
    systemPackages = [
      pkgs.proton-vpn

      pkgs.wl-clipboard-rs

      # For managing specific Proton versions for gaming with Steam
      pkgs.protonup-ng

      d_nixos_tools
    ];
  };
in
  programs // environment // core-system // core-home-manager // audio
