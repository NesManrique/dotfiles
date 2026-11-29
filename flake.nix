{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # Pin Codex 0.167.0 independently of nixup; its Linux binary is cached.
    nixpkgs-codex.url = "github:nixos/nixpkgs/16b463698a5b9f20881b6c5f1150ce37e2456db9";
    # Update the version tags here before refreshing the skill inputs in flake.lock.
    matt-skills = {
      url = "github:mattpocock/skills/v1.3.2";
      flake = false;
    };
    ponytail-skills = {
      url = "github:DietrichGebert/ponytail/v5.3.3";
      flake = false;
    };
    allium-skills = {
      url = "github:juxt/allium/v3.17.0";
      flake = false;
    };
    # pstack 0.15.49 is published in the Cursor plugin monorepo.
    pstack-skills = {
      url = "github:cursor/plugins/4d5593ed7f5d978ab643800443aad3d8c131d289";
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
