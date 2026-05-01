#!/bin/bash
# ============================================================
# Copyright © Devin B. Royal. All Rights Reserved - Proprietary
# Omega Dev Machine — Safe Uninstaller / Rollback Script
# ============================================================

set -e

LOG_FILE="$HOME/omega-dev-machine-uninstall.log"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

log "=== Omega Dev Machine Uninstaller Started ==="

###############################################
# Helper: uninstall formula if installed
###############################################
uninstall_formula() {
  local pkg="$1"
  if brew list --formula | grep -q "^${pkg}\$"; then
    log "Uninstalling formula '${pkg}'…"
    brew uninstall "$pkg" || true
  else
    log "Formula '${pkg}' not installed. Skipping."
  fi
}

###############################################
# Helper: uninstall cask if installed
###############################################
uninstall_cask() {
  local pkg="$1"
  if brew list --cask | grep -q "^${pkg}\$"; then
    log "Uninstalling cask '${pkg}'…"
    brew uninstall --cask "$pkg" || true
  else
    log "Cask '${pkg}' not installed. Skipping."
  fi
}

###############################################
# Helper: uninstall global npm package
###############################################
uninstall_npm_global() {
  local pkg="$1"
  if npm list -g --depth=0 "$pkg" >/dev/null 2>&1; then
    log "Removing npm global package '${pkg}'…"
    npm uninstall -g "$pkg" || true
  else
    log "npm package '${pkg}' not installed. Skipping."
  fi
}

###############################################
# 1. Remove global npm packages
###############################################
log "[1/10] Removing global npm packages…"

GLOBAL_NPM_PKGS=(
  typescript ts-node eslint prettier nodemon vite turbo nx
  create-next-app react-native-cli expo-cli
)

for pkg in "${GLOBAL_NPM_PKGS[@]}"; do
  uninstall_npm_global "$pkg"
done

###############################################
# 2. Remove Node.js ecosystem
###############################################
log "[2/10] Removing Node.js ecosystem…"

uninstall_formula node
uninstall_formula pnpm
uninstall_formula yarn

###############################################
# 3. Remove Python AI/ML venv
###############################################
log "[3/10] Removing AI/ML Python virtual environment…"

AI_ENV_DIR="$HOME/.venv/ai-ml-env"

if [ -d "$AI_ENV_DIR" ]; then
  log "Removing AI/ML venv at $AI_ENV_DIR…"
  rm -rf "$AI_ENV_DIR"
else
  log "AI/ML venv not found. Skipping."
fi

###############################################
# 4. Remove Go
###############################################
log "[4/10] Removing Go…"
uninstall_formula go

###############################################
# 5. Remove Rust toolchain
###############################################
log "[5/10] Removing Rust toolchain…"

if command -v rustup &> /dev/null; then
  log "Removing Rust via rustup…"
  rustup self uninstall -y || true
else
  log "Rust not installed. Skipping."
fi

###############################################
# 6. Remove Java (Temurin JDK)
###############################################
log "[6/10] Removing Java (Temurin)…"
uninstall_cask temurin

###############################################
# 7. Remove Docker CLI tools
###############################################
log "[7/10] Removing Docker CLI tools…"

uninstall_formula docker
uninstall_formula docker-compose

###############################################
# 8. Remove build tools
###############################################
log "[8/10] Removing build tools…"

uninstall_formula cmake
uninstall_formula ninja
uninstall_formula pkg-config
uninstall_formula make

###############################################
# 9. Remove system utilities installed by installer
###############################################
log "[9/10] Removing system utilities…"

UTILS=(
  git-lfs jq wget curl tree watch htop
)

for pkg in "${UTILS[@]}"; do
  uninstall_formula "$pkg"
done

###############################################
# 10. Cleanup
###############################################
log "[10/10] Cleaning up Homebrew caches…"
brew cleanup -s || true

log "=== Omega Dev Machine Uninstaller Complete ==="
log "Log file: $LOG_FILE"

# ============================================================
# Copyright © Devin B. Royal. All Rights Reserved - Proprietary
# ============================================================
