# AGENTS.md

zsh-starter is a public zsh setup for Debian and Ubuntu. `~/.zshrc`, `~/.zshenv` and `~/.p10k.zsh` are symlinks into `zsh/`, so an edit on the machine is an edit in this repo. `README.md` is the guide for humans; it explains each part.

To **install** or **repair** the setup on a machine, use the `install-zsh-starter` skill.

## Rules for changes

- **Public repo.** Everything here is visible to everyone. Settings for one machine belong in `~/.zshrc.local`, and secrets belong in `~/.secrets.zsh`; neither is in the repo. Use `~` or `$HOME` in paths.
- **Startup budget.** `time zsh -i -c exit` stays under 0.5 s. Measure before and after each change to `zsh/zshrc`. Load tools lazily, or with their static script, so no command forks a slow process at start.
- **Guard each tool.** Wrap each line that needs an optional tool in `(( $+commands[tool] ))` or `[[ -x path ]]`, so a machine without that tool starts with no errors.
- **Load order in `zsh/zshrc`.** `plugins=(...)`, then `~/.zshrc.local`, then `source $ZSH/oh-my-zsh.sh`, then fzf, then atuin (so atuin keeps Ctrl+R), then aliases and `~/.secrets.zsh`, and `~/.p10k.zsh` last.
- **Docs in step.** When you add, remove or rename a plugin, alias group, function or file, update its table in `README.md`. When you change what `install.sh` does, update step 3 and step 5 of the skill.
- **Test the installer** in a clean container after each change to `install.sh`. Run it twice: the second run must also pass.

    ```bash
    docker run --rm -v "$PWD:/src:ro" ubuntu:24.04 bash -c 'cp -r /src ~/zsh-starter && cd ~/zsh-starter && ./install.sh && ./install.sh && zsh -i -c exit'
    ```

## Decisions

Keep these unless the user asks to change them.

- **Powerlevel10k stays for now.** Its README states very limited support and no new features. If it breaks, the planned replacement is [Starship](https://starship.rs/). The switch changes only the prompt: the theme clone in `install.sh`, the p10k lines in `zsh/zshrc`, and `zsh/p10k.zsh`.
- **The node PATH block in `zsh/zshrc` stays while nvm is lazy.** Without it, programs started from the shell (Claude Code hooks, MCP servers, editors) do not find `node`.
- **`install.sh` updates existing clones.** An old fzf-tab hangs on the first Tab on Ubuntu 26.04, where uutils `dd` ignores `iflag=nonblock`. Running `install.sh` again must bring every clone up to date.
- **macOS is not supported yet.** The plan, in order: a `macos-latest` CI job, a Homebrew path in `install.sh` (packages and the font cask), then guards for `apt`, `batcat`, `notify-send` and `xdg-open`.
