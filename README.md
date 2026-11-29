# dotfiles

Cross-platform dotfiles and developer environment configuration managed with
Nix.

## Layout

- `modules/_home/`: reusable Home Manager feature modules shared across hosts
- `modules/home-modules.nix`: central flake export for shared Home Manager
  modules
- `modules/hosts/ubuntu-wsl/`: the active Ubuntu 24.04 WSL Home Manager target
- `modules/hosts/work-macos/`: placeholder nix-darwin host slot for the future
- `config-files/`: source-managed dotfiles reused by features
- `legacy-nix/`: previous Nix setup kept as migration reference

## Ubuntu WSL bootstrap

Run the bootstrap script from the repo root:

```bash
./scripts/bootstrap.sh
```

The script installs Nix if needed, enables flakes for the user, installs the
configuration using an existing `home-manager` command when available, and
otherwise falls back to `nix run`, then applies the `nestor-wsl`
configuration.

To set Nix-managed Zsh as the Ubuntu account's login shell, run this after
applying Home Manager:

```bash
sudo "$HOME/.nix-profile/bin/wsl-use-zsh"
```

Restart apps that already have a WSL backend running, including T3 Code.
Rerun the command after a Zsh upgrade to update the login-shell profile.

## Daily usage

Apply the current configuration:

```bash
home-manager switch --flake .#nestor-wsl
```

Inspect what the flake exports:

```bash
nix flake show
```

## Global Tooling Defaults

### Codex CLI

Codex comes from a separate `nixpkgs-codex` input pinned to revision
`16b463698a5b9f20881b6c5f1150ce37e2456db9`, providing Codex 0.167.0 with
a cached x86_64-linux binary. Other packages use the main nixpkgs input.
`nixup` preserves this explicit revision; change its URL in `flake.nix` to
upgrade Codex deliberately.

If you installed the npm version, remove it so it does not shadow the Nix binary:

```bash
npm uninstall --global --prefix "$HOME/.local" @openai/codex
```

### Nix-managed tools

The shared workstation profile currently includes:

- `direnv` and `nix-direnv` integration through Home Manager
- Go tooling for quick ad hoc work: `go`, `gopls`, `golangci-lint`, and
  `gotools`
- Nix authoring tools: `nixd` and `alejandra`

Project flakes are still the right place for pinned tool versions or
repo-specific dependencies, but the global profile is meant to be enough for
exploration and small projects without extra scaffolding.

### Agent skills

The personal keep list is managed in `modules/_home/agent-skills.nix`. It links
individual complete skill folders into `~/.agents/skills/`, leaving that parent
directory writable for agent-installed trials.

- Matt Pocock's skills are pinned to snapshot `aaf2453` (2026-05-31).
- Ponytail is pinned independently to `96608e0`.
- `commit-message` is custom. The Go skills preserve the existing installation
  as local baselines until their original sources are identified. These three
  live in `config-files/agent-skills/`.
- Codex's bundled skills remain managed by Codex.

To change the managed selection, edit the module and apply Home Manager. To
upgrade upstream skills, change their explicit revisions in `flake.nix`, update
the corresponding lock entries with `nix flake update matt-skills ponytail-skills`,
review the changed skill instructions and paths, then build and apply. Explicit
revisions keep a normal `nixup` from selecting newer skill contents automatically.

Agents can install new names as unmanaged trials. To promote a useful trial,
record its tested source revision (or check in its custom files), add its Nix
declaration, build, archive the old trial folder outside `~/.agents/skills/`, and
apply Home Manager. Managed folders resolve into the read-only Nix store; edit
their source configuration rather than using an installer to overwrite them.
Personal Codex instructions in `config-files/codex/AGENTS.md` describe this rule.

Project setup is separate: run `setup-matt-pocock-skills` once inside each project
and commit its project-specific configuration there.

## Notes

- Ubuntu WSL is managed with standalone Home Manager, not NixOS-WSL.
- The shared feature layer is designed to be reused later by a
  `nix-darwin`-based macOS host.
