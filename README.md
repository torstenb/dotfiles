# Dotfiles

My personal macOS terminal and development setup, managed with [mise](https://mise.jdx.dev/).

The repository declares command-line tools, applications, fonts, shell plugins, and configuration files in `mise.toml`. It is currently configured for **macOS on Apple Silicon**, with Zsh and the Homebrew prefix at `/opt/homebrew`. Linux and Omarchy support has not been configured or tested.

Tool versions use `latest`, so a new installation can receive newer releases than an earlier installation. This is a shared configuration, not a snapshot of exact package versions.

## What it sets up

| Area | Tools and configuration |
| --- | --- |
| Terminal | Alacritty, JetBrainsMono Nerd Font, and Tokyo Night colors |
| Shell | Zsh history, Starship prompt, autosuggestions, and syntax highlighting |
| Sessions and workspaces | tmux and Herdr |
| Search and files | fzf, fd, ripgrep, lsd, jq, zstd, and Midnight Commander |
| Editor | Neovim, the LazyVim starter configuration, and tree-sitter |
| Git and GitHub | lazygit and GitHub CLI (`gh`) |
| Coding agents | Codex and `antigravity-cli` |
| Dictation | OpenSuperWhisper |

Installing an application or coding agent does not sign you into its service. Complete any required account setup separately.

## Install on a new Mac

### 1. Install Apple's Command Line Tools

These provide Git and the compiler needed by the editor setup:

```zsh
xcode-select --install
```

Complete the installer before continuing. Skip this step if the Command Line Tools are already installed.

### 2. Install mise

Use the [mise installer](https://mise.jdx.dev/getting-started.html):

```zsh
curl -fsSL https://mise.run | sh
~/.local/bin/mise --version
```

The shell configuration in this repository expects mise at `~/.local/bin/mise`.

Homebrew does not need to be installed separately. mise installs the declared Homebrew formulae and casks directly. This does not install the `brew` command. See the [mise Homebrew documentation](https://mise.jdx.dev/bootstrap/packages/brew.html).

### 3. Clone this repository

Use the HTTPS clone URL from this repository's **Code** menu on GitHub. Keep the checkout in a permanent location, such as `~/.dotfiles`.

The commands below assume the checkout is available at `~/.dotfiles`. Adjust the directory if you keep it elsewhere.

### 4. Review and apply the configuration

Review `mise.toml`, `zshrc`, and the files under `config/`. Back up existing configuration files that you want to keep before applying the dotfiles.

```zsh
cd ~/.dotfiles
~/.local/bin/mise trust
~/.local/bin/mise bootstrap --dry-run
~/.local/bin/mise bootstrap
```

Bootstrap installs the declared packages and tools, clones the LazyVim starter, and deploys the dotfiles. Follow any prompts, including requests to create the Homebrew prefix.

Start a fresh Zsh session after bootstrap finishes:

```zsh
exec zsh
```

Then launch Neovim to let LazyVim install its plugins:

```zsh
nvim
```

If the installed Nerd Font is missing from Font Book or Alacritty falls back to another font, restart the Mac. A restart resolved this during the original setup.

## Repository layout

```text
.
├── .gitignore
├── README.md
├── mise.toml
├── zshrc
└── config/
    ├── alacritty/
    │   └── alacritty.toml
    ├── herdr/
    │   └── config.toml
    ├── starship.toml
    └── tmux/
        └── tmux.conf
```

The dotfiles deployment includes `~/.zshrc`, `~/.config/mise/config.toml`, and the corresponding Alacritty, Herdr, Starship, and tmux configuration paths. Keep the repository checkout in place after bootstrap.

LazyVim is a separate Git checkout at `~/.config/nvim`; its files are not stored in this repository. Its declaration has no `ref`, so ordinary bootstrap runs leave an existing checkout at its current commit. See [mise's repository management documentation](https://mise.jdx.dev/bootstrap/repos.html).

## Everyday use

- Press **Ctrl+R** for fuzzy shell-history search through fzf.
- Run `ll` for a detailed listing through lsd; `ls` remains available.
- Use **Ctrl+A** as the configured tmux and Herdr prefix.
- Run `mc` to open Midnight Commander.
- Run `nvim` to open Neovim with LazyVim.
- Run `gh auth login` to authenticate GitHub CLI when needed.

The shell adds `/opt/homebrew/bin` to `PATH` before activating mise, making commands installed as Homebrew formulae available alongside mise-managed tools.

## Maintenance

Run these tasks from the dotfiles checkout:

| Command | Purpose |
| --- | --- |
| `mise run check-updates` | Report tool updates and preview formula and cask upgrades. |
| `mise run update` | Install missing and upgrade declared tools, formulae, and casks. |
| `mise run check-cleanup` | Preview unused tool versions and eligible undeclared formulae and casks. |
| `mise run cleanup` | Remove the tool versions and packages selected by pruning. |

Review `check-cleanup` before running `cleanup`. Package pruning can uninstall packages that are no longer declared; it is not limited to deleting old package versions.

The update task covers tools and packages. It does not update the LazyVim starter checkout or Neovim plugins.

After changing bootstrap declarations or dotfile mappings, apply them again:

```zsh
cd ~/.dotfiles
mise bootstrap
```

After editing `zshrc`, reload it in the current shell:

```zsh
source ~/.zshrc
```

## Keeping the repository current

Review and commit configuration changes deliberately:

```zsh
git status
git diff
git add -- path/to/changed-file
git diff --cached
git commit -m "Describe the configuration change"
git push
```

Herdr logs, sockets, session state, session snapshots, and its runtime plugin lock file are excluded by `.gitignore`. Keep credentials, account tokens, and other private runtime data outside this public repository.

