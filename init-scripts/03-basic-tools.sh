#!/bin/zsh
# Install basic command-line tools via Homebrew

source "$(dirname "$0")/../utils/common.sh"

print_header "Step 3: Basic Command-Line Tools"

# Check if Homebrew is installed first
if ! command_exists brew; then
  print_error "Homebrew is not installed. Please install Homebrew first."
  log "Homebrew prerequisite not met"
  return 1
fi

# List of tools to install
declare -a TOOLS=(
  "git"
  "curl"
  "neovim"
  "fd"
  "lsd"
  "gh"
  "tldr"
  "tmux"
)

print_step "Installing command-line tools via Homebrew..."
log "Starting installation of basic tools"

local failed_tools=()
local installed_tools=()

for tool in "${TOOLS[@]}"; do
  print_step "Processing: $tool"

  # Check if already installed
  if command_exists "$tool"; then
    local version=$(brew list "$tool" 2>/dev/null || echo "installed")
    print_success "$tool is already installed"
    installed_tools+=("$tool")
    log "Tool already present: $tool"
    continue
  fi

  # Install the tool
  if run_command "brew install $tool" "Failed to install $tool"; then
    print_success "$tool installed successfully"
    installed_tools+=("$tool")
    log "Tool installed: $tool"
  else
    print_error "Failed to install $tool"
    failed_tools+=("$tool")
    log "Failed to install: $tool"
  fi
done

# Summary
echo ""
print_header "Installation Summary"

if [ ${#installed_tools[@]} -gt 0 ]; then
  print_success "Installed/verified tools (${#installed_tools[@]}):"
  for tool in "${installed_tools[@]}"; do
    echo "  ✓ $tool"
  done
fi

if [ ${#failed_tools[@]} -gt 0 ]; then
  print_error "Failed tools (${#failed_tools[@]}):"
  for tool in "${failed_tools[@]}"; do
    echo "  ✗ $tool"
  done
  log "Failed to install ${#failed_tools[@]} tool(s)"
  return 1
fi

print_success "All tools installed/verified successfully!"
log "Basic tools installation completed"
return 0
