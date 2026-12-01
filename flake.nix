{
  description = "Development flake for NixOS configuration work, includes a dev shell that installs a nix lsp (nil) and custom NixOS tools (nt)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";

    import-tree.url = "github:denful/import-tree";
    nvf.url = "github:notashelf/nvf";
    nvf-fork.url = "github:TobiasvdVen/nvf?ref=presenterm";

    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
    nixos-tools.url = "path:./nixos_tools";
    nil.url = "github:oxalica/nil";

    passivate.url = "git+https://github.com/TobiasvdVenOrg/Passivate?ref=main&submodules=1";
    gitfourchette.url = "github:TobiasvdVen/gitfourchette-nix?ref=main";
  };

  outputs = inputs: let
    f_niri = import ./outputs/packages/niri.nix;
    f_noctalia = import ./outputs/packages/noctalia.nix;

    f_buildPackages = system: let
      pkgs = import inputs.nixpkgs {
        inherit system;
      };
      unstable = import inputs.unstable {
        inherit system;
      };

      d_noctalia = f_noctalia {
        inherit pkgs;
        inherit inputs;
      };

      d_niri = f_niri {
        inherit pkgs;
        inherit inputs;
        lib = inputs.nixpkgs.lib;
        inherit d_noctalia;
      };

      d_nvim = import ./outputs/packages/nvim.nix {
        inherit inputs;
        inherit unstable;
      };
    in {
      nvim = d_nvim;
      niri = d_niri;
      noctalia = d_noctalia;
    };

    a_packages = {
      x86_64-linux = f_buildPackages "x86_64-linux";
    };

    f_create_nixos_configuration = h_host: s_system: a_packages: let
      unstable = inputs.unstable {
        system = s_system;
      };

      a_systemPackages = a_packages.${s_system};
    in
      inputs.nixpkgs.lib.nixosSystem {
        modules = [
          h_host
          ./hardware-configuration.nix
        ];

        system = s_system;

        specialArgs = {
          inherit inputs;
          inherit unstable;
          d_niri = a_systemPackages.niri;
          d_nvim = a_systemPackages.nvim;
        };
      };

    r_tobias-pc = import ./outputs/modules/nixos/roots/root_personal_tobias.nix;
    h_tobias-pc = import ./outputs/modules/nixos/hosts/host_tobias-pc.nix;
    c_tobias-pc = f_create_nixos_configuration h_tobias-pc "x86_64-linux" a_packages;
  in {
    modules = {
      nixos = {
        roots = {
          tobias-pc = r_tobias-pc;
        };

        hosts = {
          tobias-pc = h_tobias-pc;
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
    };

    packages = a_packages;
  };
}
