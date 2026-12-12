# zsh-starter

A fast, ready-to-use zsh setup for Debian and Ubuntu: Oh My Zsh, the Powerlevel10k prompt, 6 well-known plugins, fuzzy search, and a searchable shell history.
A new terminal opens in about 0.35 s.

<p align="center">
  <img src="docs/demo.webp" width="732" alt="A terminal with the zsh-starter setup. Typing git st shows a grey suggestion, which is accepted. A reminder says to use the gst alias. Tab after ls opens a fuzzy file list, filtered to tests/. Ctrl+R opens the atuin history search, which finds and runs npm test, and the tests pass.">
</p>

If you are new to zsh, read [What is in it](#what-is-in-it) first. Each part has a link and a short explanation.

## Quick start

1. Fork this repo, so your own changes have a home. Then clone your fork:

    ```bash
    git clone https://github.com/<you>/zsh-starter.git ~/dev/zsh-starter
    cd ~/dev/zsh-starter
    ```

2. Read `install.sh`. It runs `sudo apt`, downloads tools, and changes your login shell to zsh. Then run it:

    ```bash
    ./install.sh
    ```

3. Set your terminal font to **JetBrainsMono Nerd Font** (see [Font](#font)).
4. Log out and log in again.

The script makes 3 symlinks: `~/.zshrc`, `~/.zshenv` and `~/.p10k.zsh` point to the files in `zsh/`. When you edit `~/.zshrc`, you edit the repo file, and `git status` shows the change. If you already had one of these files, the script keeps it as `<file>.bak.<time>`.

**With Claude Code:** open Claude Code in the repo folder and ask it to install zsh-starter. The skill in `.claude/skills/install-zsh-starter/` makes Claude check your current setup and move your old settings to `~/.zshrc.local`. It runs the install and verifies the result.

## What is in it

### The shell

| Part | What it is | Why |
|---|---|---|
| [zsh](https://www.zsh.org/) | A shell: the program that reads the commands you type. It is compatible with most bash commands. | Better completion, globbing (`**/*.php`) and plugins. It is the default shell on macOS. |
| [Oh My Zsh](https://ohmyz.sh/) | A framework that manages zsh config, themes and plugins. | You switch on a plugin with one word in the `plugins=(...)` line. |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | A prompt theme: the line that shows the folder, the git branch and the result of the last command. | It is fast, and it shows the prompt at once ("instant prompt"). **Note:** its author gives very limited support and adds no new features. It works well. If you want a maintained alternative, look at [Starship](https://starship.rs/). |

### Plugins

| Plugin | What it does for you | How to use it |
|---|---|---|
| [git](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/git) (built in) | Short aliases for git commands, and the branch in the prompt. | `gst` = `git status`, `gco` = `git checkout`, `gl` = `git pull`, `gp` = `git push`. Run `alias \| grep git` to see all. |
| [nvm](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/nvm) (built in) | Loads [nvm](https://github.com/nvm-sh/nvm) (Node Version Manager) only when you first use `node`, `npm`, `npx`, `pnpm` or `yarn`. | Nothing to do. Loading nvm at each start costs up to 2 s. Lazy loading removes that cost. The default Node version is still on `PATH`, so programs that you start from the shell (editors, AI agent hooks, MCP servers) find `node`. |
| [rust](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/rust) (built in) | Completion for `rustup` and `cargo`. | Press Tab after `cargo `. If Rust is not installed, it does nothing. |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Shows a grey suggestion from your history while you type. | Press → (right arrow) to accept it. |
| [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Colours the command while you type: green if the command exists, red if not. | You see typos before you press Enter. |
| [zsh-completions](https://github.com/zsh-users/zsh-completions) | Extra completion definitions for many tools. | Press Tab. |
| [fzf-tab](https://github.com/Aloxaf/fzf-tab) | Replaces the Tab completion menu with a fuzzy search list. | Type `cd ` and press Tab. Type part of a name to filter. |
| [you-should-use](https://github.com/MichaelAquilina/zsh-you-should-use) | Reminds you when an alias exists for the command you typed. | Type `git status`. It tells you about `gst`. |

### Tools

| Tool | What it does | Keys |
|---|---|---|
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder: type part of a name to filter a list. | **Ctrl+T** inserts a file path. **Alt+C** goes into a folder. `vim **` + **Tab** searches paths. |
| [atuin](https://atuin.sh/) | Shell history in a database, with search by folder, time and exit code. | **Ctrl+R** opens the search. |
| [eza](https://eza.rocks/) | A modern `ls`, with git status and icons. | `show` |
| [bat](https://github.com/sharkdp/bat) | `cat` with syntax colours and line numbers. | `cat` uses it when it is installed. |

### Font

The prompt and `eza` show icons. Normal fonts do not contain them, so you need a [Nerd Font](https://www.nerdfonts.com/). `install.sh` installs **JetBrainsMono Nerd Font**. Select it in your terminal:

- **Konsole:** Settings → Edit Current Profile → Appearance → Font.
- **GNOME Terminal:** Preferences → your profile → Custom font.
- **VS Code:** set `"terminal.integrated.fontFamily": "JetBrainsMono Nerd Font"` in `settings.json`.

If you see boxes or question marks in the prompt, the terminal does not use the Nerd Font.

## Files

| File | Linked from | Content |
|---|---|---|
| `zsh/zshrc` | `~/.zshrc` | Main config: plugins, PATH, history, load order. Each line has a comment. |
| `zsh/zshenv` | `~/.zshenv` | Environment that scripts also need. zsh reads it for every shell. |
| `zsh/p10k.zsh` | `~/.p10k.zsh` | Prompt layout. |
| `zsh/aliases.zsh` | (loaded from the repo) | Aliases, grouped and commented. |
| `zsh/functions/` | (loaded from the repo) | One function per file. zsh loads each on its first call. |
| `zshrc.local.example` | copied to `~/.zshrc.local` | Template for settings of one machine. |
| `install.sh` | | Installs everything and makes the symlinks. |
| `.githooks/pre-commit` | | Stops a commit that adds something that looks like an API key. |

## Aliases

All aliases are in [`zsh/aliases.zsh`](zsh/aliases.zsh), with a comment for each group. The most useful ones:

| Alias | Command |
|---|---|
| `reload` | Apply config changes in this terminal. |
| `addalias` | Open `~/.zshrc` in your editor (`$EDITOR`, or VS Code). |
| `ll`, `la`, `l` | `ls` with details, with hidden files, in columns. |
| `show` | `eza` list with git status and icons. |
| `duh` | Size of each item in this folder, largest last. |
| `gs`, `gf`, `glf` | `git status`, fetch all remotes, pull and fetch. |
| `gitlog`, `gitlog2` | Coloured git log, oldest first, or as a graph. |
| `u`, `ug`, `i`, `r` | `sudo apt update`, `upgrade`, `install`, `remove`. |
| `alert` | Desktop notification when a long command ends: `make build; alert`. |

Run `alias` to list every alias, including the ones from the plugins.

## Functions

Each file in `zsh/functions/` is one function. The comment at the top of the file documents it.

| Function | Usage | What it does |
|---|---|---|
| `up` | `up [levels]` | Go up one or more folder levels: `up 3` = `cd ../../..`. |
| `who_port` | `who_port <port>` | Show the processes that use a TCP port (with `sudo lsof`, so all users). |
| `kill_port` | `kill_port <port>` | Force-kill the processes that use a TCP port. |
| `kill_process` | `kill_process <term>` | Show the processes whose command line matches the term, then kill them after you confirm. |
| `gpw` | `gpw [length]` | Generate a random password with openssl (default: 64 characters). |
| `meet` | `meet [name] [-u <n>]` | Open a Google Meet room and print its URL. `-u` selects the Google account. |
| `dhere` | `dhere` | Open the current folder in Dolphin (KDE). |
| `intellij` | `intellij <path>` | Open a path in IntelliJ IDEA (needs `idea` in `PATH`). |

To add a function, create `zsh/functions/<name>` with the function body, then open a new terminal.

## Make it yours

- **Settings for one machine** go in `~/.zshrc.local`: extra plugins, PATH entries, tool paths, your own aliases. `~/.zshrc` loads it before Oh My Zsh, so `plugins+=(docker)` works. The template shows examples.
- **API keys** go in `~/.secrets.zsh` (mode 600). Never put them in the repo. The pre-commit hook stops the common key formats.
- **Prompt:** in `~/.p10k.zsh`, comment out segments in `POWERLEVEL9K_LEFT_PROMPT_ELEMENTS` or `POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS`, then run `exec zsh`. This setup already removes the OS logo and the powerline arrows. `p10k configure` starts a wizard, but it writes a new file and removes your edits.
- **More plugins:** see the [Oh My Zsh plugin list](https://github.com/ohmyzsh/ohmyzsh/wiki/Plugins). Add each name to `plugins=(...)` in `zsh/zshrc`, or to `plugins+=(...)` in `~/.zshrc.local`.

## Keep it fast

- Measure: `time zsh -i -c exit`. Find the slow parts: add `zmodload zsh/zprof` as the first line of `~/.zshrc` and `zprof` as the last line.
- Installers (conda, nvm, rustup, atuin, pyenv) often append lines to `~/.zshrc`. Because `~/.zshrc` is a symlink, these lines show in `git diff`. Move the useful ones to `~/.zshrc.local`, and delete the rest.
- Load conda with `source ~/miniconda3/etc/profile.d/conda.sh`. `conda init zsh` adds a hook that costs about 1 s at each start.
- Some tools replace a symlink with a normal file (the Oh My Zsh installer, `p10k configure`). Check with `ls -l ~/.zshrc ~/.zshenv ~/.p10k.zsh`, and run `./install.sh` again to fix the links.

## Copy terminal output to an AI assistant

The prompt icons are Nerd Font characters from the Unicode Private Use Area. When you copy them, an AI assistant gets code points with no meaning, plus the spaces that align the right prompt.

- In Claude Code, run the command with `!` (for example `! npm test`). The output goes into the conversation with no prompt.
- Or pipe the output to the clipboard: `command 2>&1 | wl-copy` on Wayland (`sudo apt install wl-clipboard`), or `| xclip -selection clipboard` on X11.
- The `show` alias prints icons. Use `ls -la` for output that you want to copy.

## Update

```bash
omz update
for d in ~/.oh-my-zsh/custom/{plugins/*,themes/powerlevel10k}/; do [ -d "$d/.git" ] && git -C "$d" pull --ff-only; done
cd ~/.fzf && git pull && ./install --bin
atuin-update
```

## Uninstall

```bash
rm ~/.zshrc ~/.zshenv ~/.p10k.zsh                      # the symlinks
ls ~/.zshrc.bak.* ~/.zshenv.bak.* 2>/dev/null          # restore your old files from here, if any
chsh -s /bin/bash                                      # back to bash at next login
```

Oh My Zsh has its own uninstaller: `uninstall_oh_my_zsh`.

## License

[MIT](LICENSE)
