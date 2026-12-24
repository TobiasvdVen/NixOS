{
  wrapper-modules,
  pkgs,
}: let
  d_noctalia = wrapper-modules.wrappers.noctalia.wrap {
    inherit pkgs;
    settings = builtins.fromTOML (builtins.readFile ./noctalia.toml);
  };
in
  d_noctalia
