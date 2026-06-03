#!/bin/zsh
# Install Oh My Zsh

source "$(dirname "$0")/../utils/common.sh"

print_header "Step 1: Oh My Zsh Installation"

# Check if Oh My Zsh is loaded in current session
if is_ohmyzsh_loaded; then
  print_success "Oh My Zsh is loaded and active"
  log "Oh My Zsh already loaded in session: $ZSH"
  return 0
fi

# Check if Oh My Zsh is installed but not loaded (requires shell restart)
if [ -d "$HOME/.oh-my-zsh" ]; then
  print_success "Oh My Zsh is installed but not loaded in current session"
  log "Oh My Zsh installed but not loaded in session"
  prompt_restart_shell
  return 0
fi

# Oh My Zsh is not installed - proceed with installation
print_step "Installing Oh My Zsh..."
log "Starting Oh My Zsh installation"

# Download and run the installation script
if run_command \
  "curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh | sh -s -- --unattended" \
  "Failed to install Oh My Zsh"; then
  print_success "Oh My Zsh installed successfully"
  log "Oh My Zsh installation completed"
else
  print_error "Oh My Zsh installation failed"
  log "Oh My Zsh installation failed"
  return 1
fi

# Check if zsh is the default shell
if [ "$SHELL" != "/bin/zsh" ]; then
  print_step "Setting zsh as default shell..."
  if run_command "chsh -s /bin/zsh" "Failed to set zsh as default shell"; then
    print_success "zsh set as default shell"
    log "zsh set as default shell"
  else
    print_error "Could not set zsh as default shell"
    log "Failed to set zsh as default shell"
    return 1
  fi
fi

print_success "Oh My Zsh installation completed"
prompt_restart_shell
log "Oh My Zsh installation completed - shell restart required"
return 0
