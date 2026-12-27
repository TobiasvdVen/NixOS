{
  description = "Development flake for NixOS configuration work, includes a dev shell that installs a nix lsp (nil) and custom NixOS tools (nt)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";

    nvf.url = "github:notashelf/nvf";
    nvf-fork.url = "github:TobiasvdVen/nvf?ref=presenterm";

    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";

    nixos-tools.url = "path:./nixos_tools";
    passivate.url = "git+https://github.com/TobiasvdVenOrg/Passivate?ref=main&submodules=1";
  };

  outputs = inputs: let
    system = "x86_64-linux";
    lib = inputs.nixpkgs.lib;

    f_allowUnfree = pkg: let
      name = lib.getName pkg;
    in
      builtins.elem name [
        "discord"
        "discord-unwrapped"
        "obsidian"
        "keymapp"
        "steam"
        "steam-unwrapped"
        "nvidia-x11"
        "nvidia-settings"
      ];

    pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfreePredicate = f_allowUnfree;
    };

    unstable = import inputs.nixpkgs-unstable {
      inherit system;
      config.allowUnfreePredicate = f_allowUnfree;
    };

    a_packages = {
      ${system} =
        import ./nix_helpers/create_custom_packages.nix {
          inherit pkgs;
          inherit unstable;
          inherit lib;
          inherit (inputs) wrapper-modules;
          inherit (inputs) nvf;
        }
        // inputs.nixos-tools.packages.${system};
    };

    m_noctalia-greeter = inputs.noctalia-greeter.nixosModules.default;
    m_home-manager = inputs.home-manager.nixosModules.default;

    r_tobias-pc = import ./outputs/modules/nixos/roots/root_personal_tobias.nix {
      inherit pkgs;
      inherit unstable;
      inherit m_noctalia-greeter;
      inherit m_home-manager;
      d_nixos-tools = a_packages.${system}.nixos_tools;
      d_niri = a_packages.${system}.niri;
      d_nvim = a_packages.${system}.nvim;
      d_passivate = inputs.passivate.packages.${system}.default;
    };

    r_monique-pc = import ./outputs/modules/nixos/roots/root_personal_monique.nix {
      inherit pkgs;
      inherit unstable;
      inherit m_home-manager;
      d_nixos-tools = a_packages.${system}.nixos_tools;
      videoDrivers = ["nvidia"];
    };

    f_create_host = import ./nix_helpers/create_host.nix;

    c_tobias-pc = f_create_host {
      inherit pkgs;
      inherit unstable;
      inherit lib;
      root = r_tobias-pc;
      name = "tobias-pc";
      stateVersion = "25.11";
    };

    c_monique-pc = f_create_host {
      inherit pkgs;
      inherit unstable;
      inherit lib;
      root = r_monique-pc;
      name = "monique-pc";
      stateVersion = "26.05";
    };

    t_zTests = import ./nix_helpers/z_tests.nix;
  in {
    modules = {
      nixos = {
        roots = {
          tobias-pc = r_tobias-pc;
        };

        cores = {
          home-manager = import ./outputs/modules/nixos/cores/core_home_manager.nix;
          personal = import ./outputs/modules/nixos/cores/core_personal.nix;
          system = import ./outputs/modules/nixos/cores/core_system.nix;
        };
      };

      nvf = {
        roots = {
          nvim-tobias = import ./outputs/modules/nvf/roots/root_nvim-tobias.nix;
        };

        core = import ./outputs/modules/nvf/core.nix;
        assistant = import ./outputs/modules/nvf/assistant.nix;
        keymaps = import ./outputs/modules/nvf/keymaps.nix;
        lsp = import ./outputs/modules/nvf/lsp.nix;
        overseer = import ./outputs/modules/nvf/overseer.nix;
        theme = import ./outputs/modules/nvf/theme.nix;
      };

      home-manager = {};
    };

    nixosConfigurations = {
      tobias-pc = c_tobias-pc;
      monique-pc = c_monique-pc;
    };

    packages = a_packages;

    unitTests = {
      inherit t_zTests;
    };
  };
}
