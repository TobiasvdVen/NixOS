{...}: let
  imports = [
    ./../core.nix

    ./../keymaps.nix
    ./../overseer.nix
    ./../theme.nix
    ./../assistant.nix
    ./../lsp.nix
    #./../submodules/presenterm.nix
  ];
in {
  inherit imports;
}
