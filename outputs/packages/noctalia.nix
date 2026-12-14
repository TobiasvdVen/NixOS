{
  wrapper-modules,
  pkgs,
}: let
  d_noctalia = wrapper-modules.wrappers.noctalia.wrap {
    inherit pkgs;
    #settings = (builtins.fromJSON (builtins.readFile ./noctalia.json)).settings;
  };
in
  d_noctalia
