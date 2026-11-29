{
  inputs,
  pkgs,
  ...
}: let
  d_noctalia = inputs.wrapper-modules.wrappers.noctalia-shell.wrap {
    inherit pkgs;
    settings = (builtins.fromJSON (builtins.readFile ./noctalia.json)).settings;
  };
in
  d_noctalia
