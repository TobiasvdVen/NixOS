#README

## Hungarian Type Notation

### c_

`Configuration`, type returned by `nixosSystem`. Subtype of `a_`.

### h_

`Host`, an aggregate of a hardware-configuration, a `Root` and a
`networking.hostName` value. A `Host` is a `Module`, and combined with a
`specialArgs` is intended to be passed to `nixosSystem` as the single element in
the `modules` array. Subtype of `m_`.

### m_

`Module`, a function to be imported in a module system. Subtype of `f_`.

### r_

`Root`, a module that serves as the root of the composition of a larger system,
by importing all relevent modules. For example, a `Host` represents a root with
a name and a hardware configuration. Subtype of `m_`.

### f_

`Function`, for a plain function that is not more specialized like a `Module` or
`Host`.

### a_

`Attribute Set`, for a plain set that is not more specialized like a
`Configuration`.

### d_

`Derivation`. This type can be part of the `apps` flake output and represents
some "installable", often with an executable file.

### n_

`NeovimConfiguration`, type returned by `nvf.lib.neovimConfiguration`.

### t_

`Attribute Set`, but one that specifically contains attributes that begin with
"test" and otherwise match the expected format for `nix-unit`.

## Structure

### Directories

#### hosts

A host is a root module that imports a configuration module from
`/modules/nixos/configurations`, the `hardware-configuration` modules, and sets
a `networking.hostName` value. This single module can then be passed to
`nixpkgs.lib.nixosSystem` to produce a configuration that is ready to be applied
to a machine.

#### modules

A module is a function that takes arguments that are supplied by a module
system, typically like: `pkgs`, `lib`.

##### nixos

These are modules designed for use with the NixOS module system. In this repo,
`system` is also assumed to be available in these modules, the flake root is
expected to pass `system` to each `nixosSystem` invocation with `specialArgs`.

###### configurations

A configuration is a module that aggregates other modules. Together with a
`host` to apply a name and hardware-configuration, this forms the totality of a
system specification.

##### nvf

These modules are designed for use with the nvf module system. They compose a
Neovim configuration with `nvf.lib.neovimConfiguration`.

##### home_manager

These modules are designed for use with the home-manager module system. They
represent a home setup for a particular user.

#### packages

Packages are programs produced by this repo that are ready to use with
`nix run`.

### Flake

The root flake in this repo aggregates outputs, some of which are only used for
a single host/system, so they are available for potential re-use from other
flakes.

It is responsible for creating the hosts that are managed by the flake, and
expose the modules and packages of those hosts (as well as the hosts themselves,
by passing them to `nixosSystem`) in the flake outputs.

#### nixosConfigurations

A configuration is the type that is returned by `nixpkgs.lib.nixosSystem`. They
are what a `nixos-rebuild` operates on. For some reason these are called
`nixosConfigurations` but are created by a function called `nixosSystem`. This
repo has chosen to adopt the naming convention from the flake output, that is:
`nixosConfigurations`.

# Old

To rebuild NixOS:

- Ensure 'rebuild.sh' is executable (chmod +x rebuild.sh if needed)
- sudo ./rebuild.sh

To deploy homelab:

- sudo nixos-rebuild switch --build-host deploy@192.168.178.30 --target-host
  deploy@192.168.178.30 --flake path:.#homelab --sudo --ask-sudo-password

nixos-rebuild will ask for a password multiple times:

[sudo] password for tobias@192.168.178.30: building the system configuration...
(tobias@192.168.178.30) Password: (tobias@192.168.178.30) Password:
(tobias@192.168.178.30) Password: tobias@192.168.178.30's password:

The first is the user's (in this case 'tobias') password, as if running sudo on
the target machine as that user. The next 3 are the SSH key password (which may
be empty, depending on the key). The final password is again the user's
password, as if running sudo on the target machine as that user.
