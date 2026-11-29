{...}: let
  modules = [
    ./modules/core.nix

    ./modules/keymaps.nix
    ./modules/overseer.nix
    ./modules/theme.nix
    ./modules/assistant.nix
    ./modules/lsp.nix
    ./modules/presenterm.nix
  ];
in
  modules
