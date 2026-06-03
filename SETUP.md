# System Setup Wizard

Automated initialization script for macOS system setup. Installs essential tools and configures your development environment step by step.

## Quick Start

```bash
cd /path/to/configs
./install.sh
```

## What It Does

The wizard walks you through a series of initialization steps in a structured, menu-driven interface:

### Available Steps

1. **Oh My Zsh** - Installs and configures the Oh My Zsh framework
   - Checks if loaded in current session (`$ZSH` variable)
   - If installed but not loaded: prompts to restart shell
   - If not installed: installs and prompts for shell restart
   - Sets zsh as default shell
   - File: `init-scripts/01-ohmyzsh.sh`

2. **Homebrew** - Installs the Homebrew package manager
   - Checks if already installed
   - Verifies successful installation
   - Adds `eval "$(brew shellenv)"` to `~/.zshrc`
   - Reloads `~/.zshrc` to activate environment
   - File: `init-scripts/02-homebrew.sh`

3. **Basic Tools** - Installs essential command-line tools via Homebrew
   - Checks if Homebrew is installed first
   - Installs: `git`, `curl`, `neovim`, `fd`, `lsd`, `gh`, `tldr`, `tmux`
   - Idempotent (skips already installed tools)
   - File: `init-scripts/03-basic-tools.sh`

4. **Zsh Configuration** - Configures `~/.zshrc` file
   - Creates backup of original `~/.zshrc`
   - Removes all commented lines
   - Changes theme from `robbyrussell` to `ys`
   - Reloads configuration
   - File: `init-scripts/04-zshrc-config.sh`

## Features

- **Interactive Menu**: Choose which steps to run individually or all at once
- **Idempotent**: Safe to run multiple times (checks for existing installations)
- **Logging**: All actions logged to `.logs/` directory
- **Error Handling**: Graceful failure with clear error messages
- **Progress Tracking**: Visual feedback on completed steps

## Menu Options

```
0) Run all remaining steps  - Execute all incomplete steps in order
1) Oh My Zsh              - Install/verify Oh My Zsh
2) Homebrew               - Install/verify Homebrew
3) Basic Tools            - Install essential CLI tools (git, neovim, etc)
4) Zsh Configuration      - Configure ~/.zshrc (remove comments, set theme)
q) Quit                   - Exit the wizard
```

## How It Works

1. Each step is a standalone shell script in `init-scripts/`
2. The main `install.sh` orchestrates execution and tracks state
3. Common utilities (colors, logging, prompts) are in `utils/common.sh`
4. Checks for existing installations before running
5. Returns to menu after each step for full control

## Log Files

Logs are saved to `.logs/configs-init-YYYYMMDD-HHMMSS.log`

View recent logs:
```bash
tail -f .logs/configs-init-*.log
```

## Adding New Steps

To add a new initialization step:

1. Create `init-scripts/NN-description.sh` (increment NN)
2. Add source directive: `source "$(dirname "$0")/../utils/common.sh"`
3. Use common functions: `print_step`, `print_success`, `run_command`, etc.
4. Return 0 on success, 1 on failure
5. Update `install.sh`: add to `STEPS` and `STEP_NAMES` arrays

Example:
```bash
#!/bin/zsh
source "$(dirname "$0")/../utils/common.sh"

print_header "Step N: Description"

if command_exists mytool; then
  print_success "mytool already installed"
  return 0
fi

print_step "Installing mytool..."
if run_command "curl ... | install" "Failed to install"; then
  print_success "mytool installed"
  return 0
else
  return 1
fi
```

## Requirements

- macOS with zsh/bash
- curl (for downloading installers)
- Internet connection
- Administrator access (for some installations)

## Troubleshooting

**Script not executing**: Make sure it's executable
```bash
chmod +x install.sh
```

**Permission denied on installation**: May need `sudo` for certain steps (handled per-step)

**Check logs for details**:
```bash
tail -100 .logs/configs-init-*.log
```

## Important: Shell Restart Flow

After installing **Oh My Zsh** for the first time, the wizard will prompt you to:

1. Exit the current shell session: `exit`
2. Start a new terminal session
3. Re-run the wizard: `./install.sh`

This is necessary because Oh My Zsh needs to be loaded in the current shell session to continue with subsequent steps (like installing tools via Homebrew).

The wizard intelligently detects whether Oh My Zsh is loaded by checking the `$ZSH` environment variable:
- If `$ZSH == $HOME/.oh-my-zsh`: already loaded, proceed
- If directory exists but `$ZSH` is not set: not loaded, prompt for restart
- If directory doesn't exist: install and prompt for restart

## Notes

- Scripts are idempotent (safe to re-run)
- Checks for existing installations before installing
- Uses unattended installation flags where available
- All operations logged for debugging
- Oh My Zsh requires a shell restart after installation
