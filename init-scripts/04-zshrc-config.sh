#!/bin/zsh
# Configure ~/.zshrc - remove comments and set theme

source "$(dirname "$0")/../utils/common.sh"

print_header "Step 4: Zsh Configuration"

local zshrc_file="$HOME/.zshrc"

if [ ! -f "$zshrc_file" ]; then
  print_error "~/.zshrc not found"
  log "~/.zshrc file not found"
  return 1
fi

# Create backup
print_step "Creating backup of ~/.zshrc..."
if ! backup_file "$zshrc_file"; then
  print_error "Failed to backup ~/.zshrc"
  log "Failed to backup ~/.zshrc"
  return 1
fi
print_success "Backup created"

# Remove commented lines
print_step "Removing commented lines..."
local temp_file="${zshrc_file}.tmp"

grep -v '^[[:space:]]*#' "$zshrc_file" > "$temp_file"
if [ $? -eq 0 ]; then
  mv "$temp_file" "$zshrc_file"
  print_success "Removed commented lines"
  log "Removed commented lines from ~/.zshrc"
else
  print_error "Failed to remove commented lines"
  rm -f "$temp_file"
  log "Failed to remove commented lines"
  return 1
fi

# Change theme to "ys"
print_step "Changing theme to 'ys'..."
sed -i '' 's/^ZSH_THEME="robbyrussell"/ZSH_THEME="ys"/' "$zshrc_file"

if grep -q 'ZSH_THEME="ys"' "$zshrc_file"; then
  print_success "Theme changed to 'ys'"
  log "Theme changed to 'ys' in ~/.zshrc"
else
  print_error "Failed to change theme"
  log "Failed to change theme to 'ys'"
  return 1
fi

# Reload .zshrc
print_step "Reloading ~/.zshrc..."
if reload_zshrc; then
  print_success "Configuration applied successfully"
  log "Configuration applied and ~/.zshrc reloaded"
else
  print_error "Failed to reload ~/.zshrc"
  log "Failed to reload ~/.zshrc"
  return 1
fi

return 0
