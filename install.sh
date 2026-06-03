#!/bin/zsh
# Main installation wizard - orchestrates all setup steps

set -e

# Setup
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
export LOG_DIR="${SCRIPT_DIR}/.logs"

source "${SCRIPT_DIR}/utils/common.sh"

# Available steps
declare -a STEPS=(
  "01-ohmyzsh.sh"
  "02-homebrew.sh"
  "03-basic-tools.sh"
  "04-zshrc-config.sh"
)

declare -a STEP_NAMES=(
  "Oh My Zsh"
  "Homebrew"
  "Basic Tools"
  "Zsh Configuration"
)

# Track completion
declare -A STEP_STATUS

initialize_status() {
  for step in "${STEPS[@]}"; do
    STEP_STATUS["$step"]=0
  done
}

print_menu() {
  clear
  print_header "System Setup Wizard"

  echo -e "Available steps:\n"

  for i in "${!STEPS[@]}"; do
    local step="${STEPS[$i]}"
    local name="${STEP_NAMES[$i]}"
    local status="⭕"

    [ "${STEP_STATUS[$step]}" -eq 1 ] && status="✓"

    printf "  %d) %s  $status\n" $((i+1)) "$name"
  done

  echo ""
  echo "  0) Run all remaining steps"
  echo "  q) Quit"
  echo ""
}

run_step() {
  local step_file="$1"
  local step_index="$2"

  if [ "${STEP_STATUS[$step_file]}" -eq 1 ]; then
    print_info "Step already completed"
    return 0
  fi

  local step_path="${SCRIPT_DIR}/init-scripts/${step_file}"

  if [ ! -f "$step_path" ]; then
    print_error "Step file not found: $step_path"
    return 1
  fi

  print_info "Executing: $step_file"
  log "Starting step: $step_file"

  if source "$step_path"; then
    STEP_STATUS["$step_file"]=1
    log "Step completed successfully: $step_file"
    return 0
  else
    print_error "Step failed: $step_file"
    log "Step failed: $step_file"
    return 1
  fi
}

run_all_remaining() {
  local failed=0

  for i in "${!STEPS[@]}"; do
    local step="${STEPS[$i]}"

    if [ "${STEP_STATUS[$step]}" -eq 0 ]; then
      run_step "$step" "$i" || ((failed++))
      echo ""
    fi
  done

  if [ $failed -eq 0 ]; then
    print_success "All steps completed successfully!"
  else
    print_error "$failed step(s) failed"
  fi
}

# Main loop
initialize_status

print_header "System Setup Wizard - macOS"
print_info "This wizard will guide you through the initial system setup."
print_info "Logs are being saved to: $LOG_DIR"
wait_continue

while true; do
  print_menu
  read -r "choice?${YELLOW}Select an option:${NC} "

  case "$choice" in
    0)
      run_all_remaining
      wait_continue
      ;;
    [1-9]|[0-9][0-9])
      local index=$((choice - 1))
      if [ $index -ge 0 ] && [ $index -lt ${#STEPS[@]} ]; then
        echo ""
        run_step "${STEPS[$index]}" "$index"
        echo ""
        wait_continue
      else
        print_error "Invalid option"
        wait_continue
      fi
      ;;
    [qQ])
      print_info "Exiting wizard"
      echo ""
      print_log_location
      exit 0
      ;;
    *)
      print_error "Invalid option"
      wait_continue
      ;;
  esac
done
