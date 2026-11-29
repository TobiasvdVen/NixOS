{...}: let
  imports = [
    ./../modules/core.nix

    ./../modules/keymaps.nix
    ./../modules/overseer.nix
    ./../modules/theme.nix
    ./../modules/assistant.nix
    ./../modules/lsp.nix
    #./../submodules/presenterm.nix
  ];
in {
  inherit imports;
}
