{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ./../cores/core_system.nix
    ./../cores/core_home_manager.nix
    ./../features/audio.nix
  ];

  programs.steam = {
    enable = true;
  };
  programs.gamemode.enable = true;

  programs.firefox.enable = true;

  environment.systemPackages = [
    pkgs.proton-vpn

    pkgs.wl-clipboard-rs

    # For managing specific Proton versions for gaming with Steam
    pkgs.protonup-ng

    inputs.nixos-tools.packages.${pkgs.system}.nixos_tools
  ];
}
