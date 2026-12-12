{
  pkgs,
  unstable,
  lib,
  wrapper-modules,
  nvf,
}: let
  d_noctalia = import ./../outputs/packages/noctalia.nix {
    inherit pkgs;
    inherit wrapper-modules;
  };

  d_niri = import ./../outputs/packages/niri.nix {
    inherit pkgs;
    inherit lib;
    inherit wrapper-modules;
    inherit d_noctalia;
  };

  d_nvim = import ./../outputs/packages/nvim.nix {
    inherit unstable;
    inherit nvf;
  };
in {
  nvim = d_nvim;
  niri = d_niri;
  noctalia = d_noctalia;
}
