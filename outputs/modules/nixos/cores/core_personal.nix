{
  pkgs,
  d_nixos-tools,
}: let
  z = import ./../../../../nix_helpers/z.nix;
  zz = import ./../../../../nix_helpers/zz.nix;

  core-system = import ./../cores/core_system.nix pkgs;
  core-home-manager = import ./../cores/core_home_manager.nix;

  audio = import ./../features/audio.nix;

  z_environment = {
    systemPackages = [
      pkgs.proton-vpn

      pkgs.wl-clipboard-rs

      # For managing specific Proton versions for gaming with Steam
      pkgs.protonup-ng

      d_nixos-tools
    ];
  };

  environment.systemPackages =
    core-system.environment.systemPackages
    ++ z_environment.systemPackages;

  core-system' = builtins.removeAttrs core-system ["environment"];

  self = {
    programs = {
      steam.enable = true;
      gamemode.enable = true;
    };

    inherit environment;
  };
in
  z [
    (zz self "self")
    (zz core-system' "core-system'")
    (zz core-home-manager "core-home-manager")
    (zz audio "audio")
  ]
