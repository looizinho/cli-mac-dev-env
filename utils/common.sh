#!/bin/zsh
# Common utilities for initialization scripts

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging
LOG_FILE="${LOG_DIR:-/tmp}/configs-init-$(date +%Y%m%d-%H%M%S).log"

# Initialize logging directory
mkdir -p "$(dirname "$LOG_FILE")"

print_header() {
  echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BLUE}$1${NC}"
  echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
}

print_step() {
  echo -e "${YELLOW}→${NC} $1"
}

print_success() {
  echo -e "${GREEN}✓${NC} $1"
}

print_error() {
  echo -e "${RED}✗${NC} $1"
}

print_info() {
  echo -e "${BLUE}ℹ${NC} $1"
}

log() {
  echo "[$(date +'%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Check if command exists
command_exists() {
  command -v "$1" > /dev/null 2>&1
}

# Ask user for confirmation (returns 0 for yes, 1 for no)
ask_yes_no() {
  local prompt="$1"
  local response

  while true; do
    read -r "response?${YELLOW}?${NC} $prompt (y/n): "
    case "$response" in
      [yY][eE][sS]|[yY]) return 0 ;;
      [nN][oO]|[nN]) return 1 ;;
      *) echo "Please answer yes or no." ;;
    esac
  done
}

# Run a command and handle errors
run_command() {
  local cmd="$1"
  local error_msg="$2"

  if ! eval "$cmd" >> "$LOG_FILE" 2>&1; then
    print_error "$error_msg"
    log "FAILED: $cmd"
    return 1
  fi
  return 0
}

# Wait for user to continue
wait_continue() {
  read -r "?${YELLOW}Press Enter to continue...${NC}"
}

print_log_location() {
  print_info "Complete log saved to: $LOG_FILE"
}

# Check if Oh My Zsh is loaded in current session
is_ohmyzsh_loaded() {
  [ -n "$ZSH" ] && [ "$ZSH" = "$HOME/.oh-my-zsh" ]
}

# Prompt to restart shell
prompt_restart_shell() {
  echo ""
  print_info "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  print_info "Shell restart required!"
  print_info ""
  print_info "Please exit the current shell and start a new session:"
  print_info "  exit"
  print_info ""
  print_info "Then re-run the wizard:"
  print_info "  ./install.sh"
  print_info "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
}

# Add a line to ~/.zshrc if it doesn't already exist
add_to_zshrc() {
  local line="$1"
  local zshrc_file="$HOME/.zshrc"

  if [ ! -f "$zshrc_file" ]; then
    echo "$line" > "$zshrc_file"
    return 0
  fi

  if grep -Fxq "$line" "$zshrc_file" 2>/dev/null; then
    return 0
  fi

  echo "" >> "$zshrc_file"
  echo "$line" >> "$zshrc_file"
  return 0
}

# Reload ~/.zshrc in current session
reload_zshrc() {
  if [ -f "$HOME/.zshrc" ]; then
    source "$HOME/.zshrc"
    return 0
  fi
  return 1
}

# Backup a file
backup_file() {
  local file="$1"
  local timestamp=$(date +%Y%m%d-%H%M%S)

  if [ -f "$file" ]; then
    local backup="${file}.backup-${timestamp}"
    cp "$file" "$backup"
    log "Backup created: $backup"
    return 0
  fi
  return 1
}
