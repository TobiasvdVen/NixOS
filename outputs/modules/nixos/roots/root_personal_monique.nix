{
  pkgs,
  unstable,
  m_home-manager,
  d_nixos-tools,
  videoDrivers,
}: let
  z = import ./../../../../nix_helpers/z.nix;
  zz = import ./../../../../nix_helpers/zz.nix;

  a_core-personal = import ./../cores/core_personal.nix {
    inherit pkgs;
    inherit d_nixos-tools;
  };

  a_kde = import ./../features/kde.nix;
  a_xserver = import ./../features/xserver.nix {inherit videoDrivers;};

  z_home-manager = {
    users = {
      monique = import ./../../home-manager/home_monique.nix {
        inherit pkgs;
        inherit unstable;
      };
    };
  };

  z_hardware = {
    graphics.enable = true;
    nvidia = {
      open = true;
      modesetting.enable = true;
      powerManagement = {
        enable = false;
        finegrained = false;
      };
      nvidiaSettings = true;

      # We use this branch temporarily to get an older nvidia driver version (615.78.08), since the default and unstable versions on 26.11 have issues
      branch = "new_feature";
    };
  };

  hardware = z [(zz z_hardware "z_hardware") (zz a_core-personal.hardware "a_core-personal")];

  home-manager = z [(zz z_home-manager "z_home-manager") (zz a_core-personal.home-manager "a_core-personal")];

  services = z [(zz a_kde.services "a_kde") (zz a_core-personal.services "a_core-personal")];

  a_kde' = builtins.removeAttrs a_kde ["services"];
  a_core-personal' = builtins.removeAttrs a_core-personal ["home-manager" "services" "hardware"];

  self = {
    inherit services;
    inherit home-manager;
    inherit hardware;

    imports = [
      m_home-manager
      a_xserver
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
  ]
