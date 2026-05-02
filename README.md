# scripts

Personal setup scripts for Unix-like systems.

## Usage

Review the script before running it:

```sh
curl -fsSL https://raw.githubusercontent.com/Glitchyi/scripts/main/setup.sh
```

Run it:

```sh
curl -fsSL https://raw.githubusercontent.com/Glitchyi/scripts/main/setup.sh | sh
```

## What it configures

- Installs Oh My Zsh if it is missing.
- Installs the Powerlevel10k theme if it is missing.
- Sets `ZSH_THEME="powerlevel10k/powerlevel10k"` in `~/.zshrc`.
- Creates timestamped backups before editing existing files.

The script is written to be safe to run multiple times.
