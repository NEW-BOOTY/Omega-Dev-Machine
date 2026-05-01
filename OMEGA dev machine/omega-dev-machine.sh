#!/bin/bash
# ============================================================
# Copyright © Devin B. Royal. All Rights Reserved - Proprietary
# Polyglot Dev Machine + AI/ML Workstation + Zero-Conflict Setup
# ============================================================

set -e

LOG_FILE="$HOME/omega-dev-machine-install.log"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

log "=== Omega Dev Machine Installer Started ==="

###############################################
# 0. Detect architecture
###############################################
ARCH=$(uname -m)
log "Detected architecture: $ARCH"

###############################################
# 1. Install Homebrew if missing
###############################################
if ! command -v brew &> /dev/null; then
  log "[1/12] Homebrew not found. Installing…"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ "$ARCH" = "arm64" ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    eval "$(/usr/local/bin/brew shellenv)"
  fi
else
  log "[1/12] Homebrew already installed. Skipping."
fi

brew update || true

###############################################
# Helper: install formula if missing
###############################################
install_formula() {
  local pkg="$1"
  if brew list --formula | grep -q "^${pkg}\$"; then
    log "Formula '${pkg}' already installed. Skipping."
  else
    log "Installing formula '${pkg}'…"
    brew install "$pkg"
  fi
}

###############################################
# Helper: install cask if missing
###############################################
install_cask() {
  local pkg="$1"
  if brew list --cask | grep -q "^${pkg}\$"; then
    log "Cask '${pkg}' already installed. Skipping."
  else
    log "Installing cask '${pkg}'…"
    brew install --cask "$pkg"
  fi
}

###############################################
# Helper: install global npm package if missing
###############################################
install_npm_global() {
  local pkg="$1"
  if npm list -g --depth=0 "$pkg" >/dev/null 2>&1; then
    log "npm global package '${pkg}' already installed. Skipping."
  else
    log "Installing npm global package '${pkg}'…"
    npm install -g "$pkg"
  fi
}

###############################################
# 2. Core system utilities
###############################################
log "[2/12] Installing core system utilities…"

install_formula git
install_formula git-lfs
install_formula jq
install_formula wget
install_formula curl
install_formula tree
install_formula watch
install_formula htop

###############################################
# 3. Node.js + JS/TS ecosystem
###############################################
log "[3/12] Setting up Node.js + JS/TS ecosystem…"

install_formula node
install_formula pnpm
install_formula yarn

# Ensure npm is available
if ! command -v npm &> /dev/null; then
  log "ERROR: npm not found after Node install. Aborting."
  exit 1
fi

install_npm_global typescript
install_npm_global ts-node
install_npm_global eslint
install_npm_global prettier
install_npm_global nodemon
install_npm_global vite
install_npm_global turbo
install_npm_global nx
install_npm_global create-next-app
install_npm_global react-native-cli
install_npm_global expo-cli

###############################################
# 4. Python ecosystem + AI/ML base
###############################################
log "[4/12] Setting up Python ecosystem…"

install_formula python
install_formula pipx
pipx ensurepath || true

# Use python3/pip3 explicitly
PYTHON_BIN=$(command -v python3 || command -v python)
PIP_BIN=$(command -v pip3 || command -v pip)

log "Using Python: $PYTHON_BIN"
log "Using pip: $PIP_BIN"

# Create a dedicated AI/ML venv to avoid conflicts
AI_ENV_DIR="$HOME/.venv/ai-ml-env"
mkdir -p "$HOME/.venv"

if [ -d "$AI_ENV_DIR" ]; then
  log "AI/ML virtualenv already exists at $AI_ENV_DIR. Skipping creation."
else
  log "Creating AI/ML virtualenv at $AI_ENV_DIR…"
  $PYTHON_BIN -m venv "$AI_ENV_DIR"
fi

# Activate venv
# shellcheck disable=SC1090
source "$AI_ENV_DIR/bin/activate"

log "Installing AI/ML Python packages into isolated venv…"

$PIP_BIN install --upgrade pip
$PIP_BIN install numpy scipy pandas scikit-learn matplotlib seaborn jupyter jupyterlab
$PIP_BIN install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
$PIP_BIN install tensorflow
$PIP_BIN install jax jaxlib
$PIP_BIN install onnx onnxruntime
$PIP_BIN install "transformers[torch]" datasets accelerate
$PIP_BIN install sentencepiece

deactivate

###############################################
# 5. Go language
###############################################
log "[5/12] Installing Go…"
install_formula go

###############################################
# 6. Rust toolchain (rustup)
###############################################
log "[6/12] Installing Rust toolchain…"

if ! command -v rustup &> /dev/null; then
  log "rustup not found. Installing…"
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  # shellcheck disable=SC1090
  source "$HOME/.cargo/env"
else
  log "rustup already installed. Updating toolchain…"
  rustup update || true
fi

###############################################
# 7. Java (Temurin JDK)
###############################################
log "[7/12] Installing Java (Temurin JDK)…"
install_cask temurin

###############################################
# 8. Docker CLI tools
###############################################
log "[8/12] Installing Docker CLI tools…"

install_formula docker
install_formula docker-compose

###############################################
# 9. Build tools
###############################################
log "[9/12] Installing build tools…"

install_formula cmake
install_formula ninja
install_formula pkg-config
install_formula make

###############################################
# 10. Zero-Conflict Environment Notes
###############################################
log "[10/12] Applying zero-conflict environment strategy…"

# We do NOT override system Python/Node/Java.
# AI/ML lives in isolated venv: $AI_ENV_DIR
# Rust via rustup in $HOME/.cargo
# Node via Homebrew in /opt/homebrew or /usr/local
# Java via Temurin cask

log "Zero-conflict strategy: runtimes isolated, no system overwrites."

###############################################
# 11. Verification summary
###############################################
log "[11/12] Verifying key tools…"

log "Node: $(node -v 2>/dev/null || echo 'not found')"
log "npm: $(npm -v 2>/dev/null || echo 'not found')"
log "pnpm: $(pnpm -v 2>/dev/null || echo 'not found')"
log "yarn: $(yarn -v 2>/dev/null || echo 'not found')"
log "Python: $($PYTHON_BIN -V 2>/dev/null || echo 'not found')"
log "Go: $(go version 2>/dev/null || echo 'not found')"
log "Rust: $(rustc --version 2>/dev/null || echo 'not found')"
log "Java: $(java -version 2>&1 | head -n 1 || echo 'not found')"
log "Docker: $(docker --version 2>/dev/null || echo 'not found')"

###############################################
# 12. Cleanup
###############################################
log "[12/12] Cleaning up Homebrew caches…"
brew cleanup -s || true

log "=== Omega Dev Machine Installer Complete ==="
log "Log file: $LOG_FILE"

# ============================================================
# Copyright © Devin B. Royal. All Rights Reserved - Proprietary
# ============================================================
