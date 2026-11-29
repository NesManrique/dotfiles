# Dotfiles

Nix-managed shell, editor, developer tooling, and agent skills for Nestor's workstation. The active target is `nestor-wsl`, a standalone Home Manager configuration for Ubuntu 24.04 on x86_64 WSL. The macOS directory holds a placeholder for a future nix-darwin configuration.

## Set up Ubuntu WSL

From the repository root, run:

```bash
bash scripts/bootstrap.sh
```

The script installs Nix if needed, enables flakes, and applies `nestor-wsl` with Home Manager. It uses the installed `home-manager` command when available and falls back to `nix run`. Conflicting files are backed up with a `.backup` suffix. If you're adapting this repository for another account, edit the username, home directory, and Git identity in the [WSL host module](modules/hosts/ubuntu-wsl/default.nix) before running it.

To make Nix-managed Zsh your WSL login shell, run this after applying the configuration:

```bash
sudo "$HOME/.nix-profile/bin/wsl-use-zsh"
```

Restart applications that already have a WSL backend running, including T3 Code. Rerun the helper after a Zsh upgrade to refresh the login-shell profile.

The WSL Git and SSH configuration uses Windows OpenSSH so it can reach the 1Password SSH agent running on Windows.

## Apply and update

Run these commands from the repository root.

| Command | What it does |
| --- | --- |
| `home-manager build --flake .#nestor-wsl` | Build a generation for review before switching. |
| `home-manager switch --flake .#nestor-wsl` | Build and activate the current configuration. The Zsh alias is `nixswitch`. |
| `nix flake update` | Refresh the flake lock file. Version-tagged inputs stay on their declared tags. |
| `nix flake show` | Inspect the flake outputs. |

The `nixup` alias updates the lock file and switches Home Manager from `~/myrepos/dotfiles`.

## Workstation tools

The [shared CLI module](modules/_home/cli.nix) installs Neovim and Vim, Git and GitHub CLI, Go and its linting and language-server tools, Node.js, Cargo, Nix tooling, and AWS, Kubernetes, and Terraform utilities. The [Zsh module](modules/_home/zsh.nix) configures Starship, oh-my-zsh, fzf, and direnv with nix-direnv. Use project flakes for dependencies and versions that belong to a particular project.

**Codex CLI** uses its own [`nixpkgs-codex` input](flake.nix) pinned to the revision that provides Codex 0.167.0 and a cached x86_64 Linux binary. To upgrade it, change the revision in `flake.nix` and run `nix flake update nixpkgs-codex`. If an npm copy installed under `~/.local` shadows the Nix binary, remove it with `npm uninstall --global --prefix "$HOME/.local" @openai/codex`.

## Agent skills

The [Home Manager skill module](modules/_home/agent-skills.nix) links each managed skill folder into `~/.agents/skills/`. The parent directory stays writable for unmanaged trials. [`flake.nix`](flake.nix) declares the tags or commits, and [`flake.lock`](flake.lock) records their exact revisions and content hashes.

| Input | Current pin | Managed selection |
| --- | --- | --- |
| `matt-skills` | `v1.3.2` | Selected Matt Pocock engineering and productivity skills |
| `ponytail-skills` | `v5.3.3` | `ponytail`, `ponytail-audit`, `ponytail-debt`, and `ponytail-review` |
| `allium-skills` | `v3.17.0` | `allium`, `distill`, `elicit`, `propagate`, `tend`, `weed`, and `witness` |
| `pstack-skills` | `4d5593e` (pstack 0.15.49) | Lauren Tan's `blast-radius`, `how`, `technical-writing`, `unslop`, and `why` |

The [local skill sources](config-files/agent-skills/) include the custom `commit-message` skill and the existing `golang-patterns` and `golang-testing` baselines. Codex manages its bundled skills separately.

### Upgrade a managed skill

1. Change the input's tag or commit in `flake.nix`.
2. Refresh that input with `nix flake update <input-name>`. For example, run `nix flake update allium-skills`.
3. Review the upstream instructions and update the skill module if a skill moved or was renamed.
4. Build and switch Home Manager.

### Try and keep a skill

Install new names under `~/.agents/skills/` as unmanaged trials. Use `realpath ~/.agents/skills/<skill-name>` to check ownership before updating an existing skill. If it resolves into `/nix/store/`, make the change in this repository and apply Home Manager. Keep bulk installer updates scoped to unmanaged skills.

To keep a trial, pin its tested upstream source or check in its local files, including any edits. Add it to the skill module and build the configuration. Archive the trial folder outside `~/.agents/skills/` before switching so Home Manager can create its link. The [personal Codex instructions](config-files/codex/AGENTS.md) carry the same policy.

For projects that use Matt Pocock's engineering workflows, run `setup-matt-pocock-skills` inside the project and commit the generated project configuration there.

## Repository layout

| Path | Contents |
| --- | --- |
| [`flake.nix`](flake.nix) and [`flake.lock`](flake.lock) | Input declarations and resolved versions |
| [`modules/hosts/ubuntu-wsl/`](modules/hosts/ubuntu-wsl/) | Active WSL host configuration |
| [`modules/hosts/work-macos/`](modules/hosts/work-macos/) | Future nix-darwin host slot |
| [`modules/_home/`](modules/_home/) and [`modules/home-modules.nix`](modules/home-modules.nix) | Reusable Home Manager modules and their flake exports |
| [`config-files/`](config-files/) | Dotfiles and local skill sources |
| [`scripts/`](scripts/) | Ubuntu WSL bootstrap script |

The previous Nix setup is available in [Git history](https://github.com/NesManrique/dotfiles/tree/3c80bbff2c730c8f2231bbc19cce5143a55946ae/legacy-nix).
