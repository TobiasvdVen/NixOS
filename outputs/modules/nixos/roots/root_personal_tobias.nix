{
  pkgs,
  unstable,
  m_noctalia-greeter,
  m_home-manager,
  d_nixos-tools,
  d_niri,
  d_nvim,
  d_passivate,
}: let
  z = import ./../../../../nix_helpers/z.nix;
  zz = import ./../../../../nix_helpers/zz.nix;

  a_core-personal = import ./../cores/core_personal.nix {
    inherit pkgs;
    inherit d_nixos-tools;
  };

  # Ensure apps like keymapp have access to ZSA devices
  a_zsa = import ./../features/zsa.nix;
  a_niri = import ./../features/niri.nix {
    inherit pkgs;
    inherit m_noctalia-greeter;
    inherit d_niri;
  };
  #a_ollama = import ./../features/ollama.nix pkgs;

  x = builtins.trace a_core-personal a_core-personal;
  programs = z [
    (zz a_niri.programs "a_niri")
    (zz x.programs "a_core-personal")
  ];

  z_services = {
    udisks2 = {
      enable = true;
    };
  };

  z_nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 16d";
    };
  };

  z_home-manager = {
    users = {
      tobias = import ./../../home-manager/home_tobias.nix {
        inherit pkgs;
        inherit unstable;
        inherit d_nvim;
        inherit d_passivate;
      };
    };
  };

  services = z [
    (zz z_services "z_services")
    (zz a_zsa.services "a_zsa")
    (zz a_core-personal.services "a_core-personal")
  ];

  nix = z [(zz z_nix "z_nix") (zz a_core-personal.nix "a_core-personal")];

  home-manager = z [(zz z_home-manager "z_home-manager") (zz a_core-personal.home-manager "a_core-personal")];

  imports =
    [
      m_home-manager
    ]
    ++ a_niri.imports;

  a_niri' = builtins.removeAttrs a_niri ["programs" "imports"];
  a_zsa' = builtins.removeAttrs a_zsa ["services"];
  a_core-personal' = builtins.removeAttrs a_core-personal ["programs" "services" "nix" "home-manager"];

  self = {
    inherit programs;
    inherit services;
    inherit nix;
    inherit home-manager;
    inherit imports;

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
  };
in
  z [
    (zz a_core-personal' "a_core-personal'")
    (zz a_niri' "a_niri'")
    (zz a_zsa' "a_zsa'")
    (zz self "self")
  ]
