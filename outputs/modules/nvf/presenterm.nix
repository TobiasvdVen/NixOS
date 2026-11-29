# Presenterm doesn't currently exist in nvf, see the flake input nvf-fork for where it was added for testing
{...}: {
  config.vim = {
    presenterm = {
      enable = true;
      setupOpts = {
        preview = {
          presentation_preview_sync = true;
        };
      };
    };
  };
}
