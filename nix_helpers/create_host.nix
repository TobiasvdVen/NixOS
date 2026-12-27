{
  pkgs,
  unstable,
  lib,
  root,
  name,
  stateVersion,
}: let
  host_module = {
    networking.hostName = name;

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = stateVersion; # Did you read the comment?

    boot.kernelPackages = unstable.linuxPackages_latest;
  };
in
  lib.nixosSystem {
    inherit pkgs;

    modules = [
      root
      host_module

      # We expect tooling to ensure a hardware-configuration.nix file is available in the parent directory (where flake.nix is)
      # Hardware configuration is not committed to version control, but generated on the machine where a system is being installed
      ./../hardware-configuration.nix
    ];
  }
