{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # Pin Codex 0.167.0 independently of nixup; its Linux binary is cached.
    nixpkgs-codex.url = "github:nixos/nixpkgs/16b463698a5b9f20881b6c5f1150ce37e2456db9";
    # Preserve the reviewed skill contents across broad nixup updates.
    matt-skills = {
      url = "github:mattpocock/skills/aaf2453fbdfe7a15c07f11d861224f34ab4b53cb";
      flake = false;
    };
    ponytail-skills = {
      url = "github:DietrichGebert/ponytail/96608e078b2d5ea607c5c3b8b5a54d1c1fba6846";
      flake = false;
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);
}
