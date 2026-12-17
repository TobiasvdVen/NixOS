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

  a_nvim = import ./../outputs/packages/nvim.nix {
    inherit unstable;
    inherit nvf;
  };
in {
  inherit (a_nvim) nvim;
  inherit (a_nvim) nvim_wasm32;
  niri = d_niri;
  noctalia = d_noctalia;
}
