# Personal skill management

- New skills may be installed normally as unmanaged trials under `~/.agents/skills/`.
- Before changing an existing personal skill, resolve its folder's symlinks. A
  target in `/nix/store/` is Nix-managed; update it through `~/myrepos/dotfiles/`
  rather than modifying, replacing, or deleting the installed folder.
- The managed selection is in `modules/_home/agent-skills.nix`, upstream revisions
  in `flake.nix`, and local skill sources in `config-files/agent-skills/`.
- Avoid bulk installer updates that include Nix-managed skills. Unmanaged trial
  skills can be updated or removed through their installer.
- Report a new trial skill's source and version or commit when available. When
  asked to keep it in Nix, pin its tested contents and preserve any local edits
  before transferring ownership to Home Manager.
