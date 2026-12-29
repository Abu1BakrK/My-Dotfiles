#!/usr/bin/env bash
# Better then #!/bin/bash, cuz it searches for bash in the usrs path. more portable and consistent

VER='0.6.0'

# saftey exits if it cant run the script
set -Eeuo pipefail # more saftey checks

# Failsafe to make sure script is never run as root
if [[ $EUID -eq 0 ]]; then
  echo "Run this as your normal user, not root/sudo (the script calls sudo itself)." >&2
  exit 1
fi

# Asks for sudo and keeps it alive for AUR install
sudo -v || {
  echo "sudo authentication failed." >&2
  exit 1
}

# kills it so it dosnt linger
(while kill -0 "$$" 2>/dev/null; do
  sleep 60
  sudo -n true 2>/dev/null || true
done) &
SUDO_KEEPALIVE_PID=$!
trap 'kill "$SUDO_KEEPALIVE_PID" 2>/dev/null || true' EXIT

# Variable sourcing
SCRI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRI_DIR/packages/vars.env"
# Failsafe to let me know it didnt source and y
: "${LF:?LF not set — check packages/vars.env}"
: "${DTFD:?DTFD not set — check packages/vars.env}"

# Starts logging and actual setup
start_log

# Ask if this is a fresh or existing installation
log ""
if [[ ! -t 0 ]]; then
  INSTALL_TYPE=y
else
  read -rp "Is this a fresh Arch Linux installation? [Y/n]: " INSTALL_TYPE || {
    log 'No input received — aborting.'
    exit 1
  }
fi

case "$INSTALL_TYPE" in
[yY][eE][sS] | [yY] | "")
  log "Starting fresh installation setup..."
  ;;
[nN] | [nN][oO])
  log "Existing installation selected."
  run_optional_setup true
  essential_service_startup true
  log "=== Optional package operation finished. ==="
  exit 0
  ;;
*)
  log "Invalid answer. Enter Y or N."
  exit 2
  ;;
esac

# Pacman.conf Changes
#pac_fix

# Updates System
#upd_sys

# Dependeices Install (dep install moved down since its fresh on arch manual insatall)
#DEP_PKG

# Yay Install
#yay_inst

# Yay Start Up
#yay_init

# Downalod mandatory/main packages
MAN_PKG

# Downalods optional packages
run_optional_setup

# Stow Dotfiles
run_stow_setup

# Starting up basic/mandatory services
essential_service_startup

# Message to signal completion and reboot
log "=== Arch Setup Initialized: $(date) (v$VER) ==="
if [[ ! -t 0 ]]; then
  log 'Non-interactive session — skipping reboot.'
else
  read -rp 'Reboot system now? [Y/n]: ' REBOOT_CHOICE || REBOOT_CHOICE=n
  case "$REBOOT_CHOICE" in
  "" | [yY] | [yY][eE][sS])
    log 'Rebooting...'
    sudo reboot
    ;;
  *)
    log "Reboot cancelled. Review logs at $LF"
    ;;
  esac
fi
