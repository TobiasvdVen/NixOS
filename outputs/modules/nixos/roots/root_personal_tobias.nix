{
  pkgs,
  m_noctalia-greeter,
  d_nixos_tools,
  d_niri,
}: let
  a_core-personal = import ./../cores/core_personal.nix {
    inherit pkgs;
    inherit d_nixos_tools;
  };

  # Ensure apps like keymapp have access to ZSA devices
  a_zsa = import ./../features/zsa.nix;
  a_niri = import ./../features/niri.nix {
    inherit pkgs;
    inherit m_noctalia-greeter;
    inherit d_niri;
  };
  a_ollama = import ./../a_ollama.nix;

  users = {
    users = {
      tobias = {
        isNormalUser = true;
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };
    };
  };

  services = {
    udisks2 = {
      enable = true;
    };
  };

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 16d";
    };
  };

  home-manager = {
    users = {
      tobias = import ./../../home-manager/home_tobias.nix;
    };
  };
in
  a_core-personal // a_zsa // a_niri // a_ollama // users // services // nix // home-manager
