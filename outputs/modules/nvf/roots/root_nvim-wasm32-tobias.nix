let
  lsp_with_wasm32 = {
    config = {
      vim = {
        lsp = {
          enable = true;

          formatOnSave = true;

          servers = {
            rust-analyzer = {
              settings = {
                "rust-analyzer" = {
                  cargo.target = "wasm32-unknown-unknown";
                };
              };
            };
          };
        };
      };
    };
  };

  imports = [
    ./../core.nix

    ./../keymaps.nix
    ./../overseer.nix
    ./../theme.nix
    ./../assistant.nix

    ./../lsp.nix
    lsp_with_wasm32
    #./../submodules/presenterm.nix
  ];
in {
  inherit imports;
}
