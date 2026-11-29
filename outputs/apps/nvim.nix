{inputs, ...}: let
  r_neovim-root = import ./../modules/nvf/roots/root_nvim-tobias.nix;
  a_neovim-configuration = inputs.nvf.lib.neovimConfiguration {
    pkgs = inputs.unstable;
    modules = [r_neovim-root];
  };
in
  a_neovim-configuration.neovim
