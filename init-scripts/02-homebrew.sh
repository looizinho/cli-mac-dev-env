#!/bin/zsh
# Install Homebrew

source "$(dirname "$0")/../utils/common.sh"

print_header "Step 2: Homebrew Installation"

# Check if Homebrew is already installed
if command_exists brew; then
  print_success "Homebrew is already installed"
  log "Homebrew already installed: $(brew --version)"

  # Still ensure shellenv is configured
  local brew_shellenv="eval \"\$(/opt/homebrew/bin/brew shellenv)\""
  if ! grep -Fxq "$brew_shellenv" "$HOME/.zshrc" 2>/dev/null; then
    print_step "Configuring Homebrew environment in ~/.zshrc..."
    add_to_zshrc "$brew_shellenv"
    reload_zshrc
    log "Homebrew shellenv configuration added to ~/.zshrc"
  fi

  return 0
fi

print_step "Installing Homebrew..."
log "Starting Homebrew installation"

# Download and run the installation script
if run_command \
  'curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh | /bin/bash' \
  "Failed to install Homebrew"; then
  print_success "Homebrew installed successfully"
  log "Homebrew installation completed"
else
  print_error "Homebrew installation failed"
  log "Homebrew installation failed"
  return 1
fi

# Verify installation
if command_exists brew; then
  print_success "Homebrew verified: $(brew --version)"
  log "Homebrew verified: $(brew --version)"
else
  print_error "Homebrew installation verification failed"
  log "Homebrew verification failed"
  return 1
fi

# Configure Homebrew environment in ~/.zshrc
print_step "Configuring Homebrew environment in ~/.zshrc..."

local brew_prefix=$(brew --prefix)
local brew_shellenv="eval \"\$(${brew_prefix}/bin/brew shellenv)\""

if add_to_zshrc "$brew_shellenv"; then
  print_success "Added Homebrew shellenv to ~/.zshrc"
  log "Added Homebrew shellenv to ~/.zshrc: $brew_shellenv"
else
  print_error "Failed to configure ~/.zshrc"
  log "Failed to add Homebrew shellenv to ~/.zshrc"
  return 1
fi

# Reload .zshrc to apply changes
print_step "Reloading ~/.zshrc..."
if reload_zshrc; then
  print_success "Environment configured successfully"
  log "Successfully reloaded ~/.zshrc"
else
  print_error "Failed to reload ~/.zshrc"
  log "Failed to reload ~/.zshrc"
  return 1
fi

return 0
