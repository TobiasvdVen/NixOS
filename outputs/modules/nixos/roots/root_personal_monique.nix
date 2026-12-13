{
  pkgs,
  m_home-manager,
  d_nixos-tools,
}: let
  z = import ./../../../../nix_helpers/z.nix;
  zz = import ./../../../../nix_helpers/zz.nix;

  a_core-personal = import ./../cores/core_personal.nix {
    inherit pkgs;
    inherit d_nixos-tools;
  };

  a_kde = import ./../features/kde.nix;
  a_xserver = import ./../features/xserver.nix;

  z_home-manager = {
    users = {
      monique = import ./../../home-manager/home_monique.nix pkgs;
    };
  };

  home-manager = z [(zz z_home-manager "z_home-manager") (zz a_core-personal.home-manager "a_core-personal")];

  services = z [(zz a_kde.services "a_kde") (zz a_core-personal.services "a_core-personal")];

  a_kde' = builtins.removeAttrs a_kde ["services"];
  a_core-personal' = builtins.removeAttrs a_core-personal ["home-manager" "services"];

  self = {
    inherit services;
    inherit home-manager;

    imports = [
      m_home-manager
    ];

    users.users = {
      monique = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
        ];
      };
    };
  };
in
  z [
    (zz self "self")
    (zz a_core-personal' "a_core-personal")
    (zz a_kde' "a_kde")
    (zz a_xserver "a_xserver")
  ]
