# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains a macOS Command Line Interface development environment and system configuration toolkit. It's designed to standardize and simplify the setup of CLI development environments on macOS.

**Repository Status**: Early stage (initial commit only). This is a configuration/documentation repository, not a traditional codebase.

## Repository Structure

- **Configuration Files** (to be added): Shell configuration files (`.zshrc`, `.bashrc`, `*.config` files, etc.)
- **Installation Scripts** (to be added): Automated setup and installation scripts
- **Documentation**: Setup guides, dependency information, and usage instructions
- `/private` (Git-excluded): Contains sensitive local configuration that should not be version-controlled

## Gitignore Pattern

- `.DS_Store` and macOS-specific files are excluded
- `/private` directory is excluded (reserved for local, non-committed configuration)

## Development Guidance

### For Contributors

1. **Configuration Organization**: Keep configuration modular and clearly documented. Group related configs by purpose (shell, editors, tools, etc.).

2. **Secrets & Credentials**: Never commit sensitive information (API keys, tokens, passwords). Use the excluded `/private` directory for local overrides.

3. **Shell Scripts**: Assume macOS (zsh/bash). Include appropriate shebang lines and make scripts executable (`chmod +x`).

4. **Documentation**: Each major configuration section should have inline comments explaining non-obvious settings and their purpose.

5. **Portability**: Provide clear instructions on dependencies and how to verify the environment is correctly configured.

## Common Tasks (To Be Defined)

As this project matures, document:
- Installation/setup command(s)
- How to verify configuration is correctly applied
- How to customize for individual user preferences
- How to update when new tools or configurations are added
