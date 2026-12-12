---
name: install-zsh-starter
description: Install zsh-starter on this machine, or repair an install whose symlinks broke. Migrates the user's old ~/.zshrc into ~/.zshrc.local and ~/.secrets.zsh.
---

# Install zsh-starter

You install this repo's zsh setup and **migrate** the user's old config, so nothing they rely on is lost. Each step ends on a check. Move on only when the check passes.

## 1. Check the machine

- `/etc/os-release` names Debian or Ubuntu (or a derivative), and `apt-get` exists. On any other OS, stop and tell the user that `install.sh` supports apt only. `README.md` lists the parts, so the user can install them by hand.
- Record the current state: `ls -l ~/.zshrc ~/.zshenv ~/.p10k.zsh ~/.zshrc.local ~/.secrets.zsh`, `echo $SHELL`, and `time zsh -i -c exit` if zsh exists.

Done when you know, for each of the 5 files, if it is missing, a real file, or a symlink, and where each symlink points.

## 2. Plan the migration

Read each real file found in step 1 (`~/.zshrc`, `~/.zshenv`; for `~/.p10k.zsh`, note only that it exists). Sort every line that is not a comment into one bucket:

- **Covered:** zsh-starter already does it (Oh My Zsh, the theme, the plugins in `zsh/zshrc`, fzf, atuin, nvm loading, aliases in `zsh/aliases.zsh`).
- **Keep:** a setting for this machine (PATH entries, `export` of tool paths, extra plugins, own aliases and functions). It goes to `~/.zshrc.local`. Rewrite slow lines the fast way:
  - `conda init` block: use `source <conda>/etc/profile.d/conda.sh`.
  - `source ~/.nvm/nvm.sh`: drop it, because the nvm plugin loads nvm lazily.
  - `pyenv init`: keep it, but tell the user its cost.
- **Secret:** an API key, a token or a password. It goes to `~/.secrets.zsh`. Never print its value. Refer to it by variable name only.
- **Dead:** it points to a path or a command that does not exist. Check each path with `ls` and each command with `command -v`.

Show the user the buckets as a table (line, bucket, reason). If their old `~/.p10k.zsh` exists, ask if they want to keep their prompt (then copy it over `zsh/p10k.zsh` after step 3) or use the zsh-starter prompt.

Done when every non-comment line has a bucket, and the user approves the table.

## 3. Run the installer

`install.sh` runs `sudo apt-get` and `chsh`, which ask for a password. Your shell has no terminal for that prompt. Ask the user to run it in their own terminal:

```bash
cd <repo path> && ./install.sh
```

Wait until they report that it ended with "Done". If it failed, read the error they paste, fix the cause, and ask them to run it again (it is safe to run again).

On a machine that already has the plugins, the installer also updates Powerlevel10k, the plugins and fzf with `git pull --ff-only`. A line "WARN: could not update <dir>" means that the clone has local changes: show the user `git -C <dir> status`, and let them decide.

Done when `ls -l ~/.zshrc ~/.zshenv ~/.p10k.zsh` shows 3 symlinks into `<repo>/zsh/`.

## 4. Write the migrated settings

- Append the **Keep** lines to `~/.zshrc.local` (the installer created it from `zshrc.local.example`), under a comment `# Migrated from the old ~/.zshrc`.
- Write the **Secret** lines to `~/.secrets.zsh`, then run `chmod 600 ~/.secrets.zsh`.
- The old files are now `~/.zshrc.bak.<time>` and `~/.zshenv.bak.<time>`. Leave them for the user to delete.

Done when each **Keep** and **Secret** line from the table is in its target file.

## 5. Verify

Run each check in a fresh shell (`zsh -i -c '...'`), and report each result:

- `time zsh -i -c exit`: no error output. Report the time next to the old time from step 1.
- `bindkey '^R'` shows `atuin-search`. `bindkey '^T'` shows `fzf-file-widget`.
- `whence -w up` shows `function`. `alias gst` exists.
- `fc-list | grep -c "JetBrainsMono Nerd Font"` is greater than 0.
- `git -C <repo> config core.hooksPath` prints `.githooks`.
- Each variable name from the **Secret** bucket is set (`[[ -n $NAME ]]`), without printing its value.

Done when every check passes, or the user knows which check failed and why.

## 6. Hand over

Tell the user:

1. Set the terminal font to "JetBrainsMono Nerd Font" (`README.md`, section "Font").
2. Log out and log in again.
3. Run `nvm install --lts` if they use Node.
4. Their old files are in `~/.zshrc.bak.*`. Delete them when the new setup works.
