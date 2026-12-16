---
name: setup-dotfiles
description: Help set up selected standalone configuration files and authored skills from this dotfiles repository on a new or shared machine. Identify the active destinations and ask for machine-specific decisions when needed.
---

# Set up these dotfiles

Use this repository as a collection of standalone files. Select the files for
the tools the user wants. A request to set up one editor or agent does not
imply a full machine setup. If this skill is running from a separate install,
locate the user's checkout before choosing files.

## Find the destinations

Confirm the target OS, shell, installed tools, and whether the machine is
personal, shared, or managed when that affects the setup. Paths in the table
are the defaults under the target user's home directory. Check overrides,
profiles, and symlinks before writing.

| Source in this repo | Destination or decision |
| --- | --- |
| `.config/nvim/` | Neovim's active config directory, reported by `stdpath('config')`. Keep `init.lua`, its Lua modules, and the plugin lockfile together. |
| `.vimrc` | The user Vim config. Confirm the path if the platform uses a different default. |
| `.zshrc` | The active Zsh startup directory, usually the home directory or `ZDOTDIR`. Machine-specific shell additions can use `~/.zshrc.local`. |
| `.p10k.zsh` | Powerlevel10k prompt config, next to `.zshrc`. `.zshrc` uses Powerlevel10k only when it is installed in Oh My Zsh's custom themes; the plugins it lists (`fzf-tab`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `zsh-history-substring-search`) live in Oh My Zsh's custom plugins. |
| `.config/zsh/kubernetes.zsh` | Opt-in Kubernetes shortcuts. Copy it and add `source ~/.config/zsh/kubernetes.zsh` to `~/.zshrc.local` only on machines that use Kubernetes. |
| `.tmux.conf` | The user tmux config. Its plugins load through tpm, cloned to `~/.tmux/plugins/tpm`. |
| `.config/kitty/` | kitty's config directory. Keep `kitty.conf` with the `dracula.conf` and `diff.conf` it uses. |
| `.gitconfig` and `.config/git/ignore` | The user Git config and the ignore file it references. Identity and other local preferences can use `~/.gitconfig.local`. |
| `.claude/settings.json` | Claude Code's user settings, respecting `CLAUDE_CONFIG_DIR` when set. |
| `.codex/config.toml` | Codex's user config, respecting `CODEX_HOME` when set. |
| `.cursor/cli-config.json` | Cursor's CLI config where supported by the installed client. |
| `.config/zed/settings.json` | Zed's user settings. Use the app to locate them if the platform or channel uses a different path. |
| `.agents/skills/<name>/` | The intended agent's supported skill directory. Copy the whole selected skill folder, including any references. Use project scope if the user only wants it in one repository. |

## Decide what to copy

- For an authorized setup, copy a selected file as a whole when its
  destination is empty. For directories, check for existing config before
  copying any part. If the destination already matches, it needs no change.
- If a destination differs, describe the conflict without printing secrets.
  Ask the user whether to keep the existing file or back it up and replace it
  with the standalone version. If the user already chose, follow that
  direction. Store any backup privately outside the checkout.
- Treat these files as complete starting points. Do not apply them as patches
  or automatically merge keys, shell lines, or directory contents into an
  existing setup. If both versions contain settings the user needs, explain
  the tradeoff and ask what the local configuration should do.
- If a file is managed by an app, organization, or another dotfiles tool,
  identify the owner and the supported way to change it. Preserve managed
  settings and unrelated files.

## Ask for context where it matters

Ask the user to choose a profile, Git identity, account or provider, project
scope, or permission mode when the answer is ambiguous and affects the
selected config. Use the user's own sign-in, credential store, or app controls
for authentication, access grants, and hook trust. Keep those choices and
machine-specific paths out of the public checkout.

An application, plugin, theme, or language server referenced by a config may
need to be installed separately. Identify what is already available and what
the requested setup actually needs. Ask before expanding the task to install
unrequested software or enable integrations on a shared or managed machine.

## Verify the result

Check syntax where practical and confirm the app reads the intended path.
If verification needs a download, sign-in, restart, or dependency the user
must supply, identify that step and the specific setting it affects. Report
which files were copied, any backup locations, and any remaining decisions.
