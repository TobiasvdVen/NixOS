{
  inputs,
  unstable,
  ...
}: let
  a_neovim-configuration = inputs.nvf.lib.neovimConfiguration {
    pkgs = unstable;
    modules = [./../modules/nvf/roots/root_nvim-tobias.nix];
  };
in
  a_neovim-configuration.neovim
