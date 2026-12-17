{
  nvf,
  unstable,
}: let
  a_neovim-configuration = nvf.lib.neovimConfiguration {
    pkgs = unstable;
    modules = [./../modules/nvf/roots/root_nvim-tobias.nix];
  };

  a_neovim-wasm32-configuration = nvf.lib.neovimConfiguration {
    pkgs = unstable;
    modules = [./../modules/nvf/roots/root_nvim-wasm32-tobias.nix];
  };
in {
  nvim = a_neovim-configuration.neovim;
  nvim_wasm32 = a_neovim-wasm32-configuration.neovim;
}
