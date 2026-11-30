{...}: {
  imports = [
    ./../cores/core_personal.nix

    # Ensure apps like keymapp have access to ZSA devices
    ./../features/zsa.nix

    ./../features/niri.nix
    ./../features/ollama.nix
  ];

  users.users = {
    tobias = {
      isNormalUser = true;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };

  services.udisks2.enable = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 16d";
  };

  home-manager.users.tobias = self.homeModules.home-tobias;
}
