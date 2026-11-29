{
  pkgs,
  inputs,
  d_niri,
  ...
}: {
  imports = [
    inputs.noctalia-greeter.nixosModules.default
  ];

  programs.niri = {
    enable = true;
    package = d_niri;
  };

  programs.noctalia-greeter = {
    enable = true;

    settings = {
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
        path = "${pkgs.bibata-cursors}/share/icons";
      };
      keyboard = {
        layout = "us";
      };
    };
  };
}
