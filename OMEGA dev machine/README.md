<!-- Copyright © 2026 Devin B. Royal. All Rights Reserved. -->

# Omega Dev Machine

**The ultimate idempotent development environment installer and safe uninstaller.**

One script to deploy a full-stack, polyglot, AI/ML-ready workstation — and one script to cleanly roll it all back.

[![License: Proprietary](https://img.shields.io/badge/License-Proprietary-red.svg)](#license)
[![Platform: macOS | Linux | WSL](https://img.shields.io/badge/Platform-macOS%20%7C%20Linux%20%7C%20WSL-blue.svg)](#requirements)
[![Status: Production](https://img.shields.io/badge/Status-Production-brightgreen.svg)](#)

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Uninstallation](#uninstallation)
- [Safety Notes](#safety-notes)
- [File Structure](#file-structure)
- [License](#license)

---

## Overview

**Omega Dev Machine** combines three powerhouse modules into a single, zero-friction deployment:

| Module | Description |
|---|---|
| **Polyglot Dev Machine** | Languages, runtimes, and toolchains for JavaScript/TypeScript, Python, Rust, Go, Ruby, and more |
| **Full AI/ML Workstation** | PyTorch, TensorFlow, Jupyter, Ollama, and supporting libraries — ready for training and inference |
| **Zero-Conflict Environment Manager** | Version managers, virtual environments, and isolation layers that prevent dependency collisions |

The installer is **idempotent** — run it as many times as you want. It detects what is already present and skips it, so you never waste time reinstalling tools or risk clobbering existing configurations.

---

## Features

### Installer (`omega-dev-machine.sh`)

- **Idempotent execution** — safely re-run without side effects; existing tools are detected and skipped
- **Auto-detect & auto-install** — probes the system for missing components and installs only what is needed
- **Cross-platform** — supports macOS (Apple Silicon & Intel), Linux, and WSL
- **Polyglot runtimes** — Node.js (via nvm), Python (via pyenv), Rust (via rustup), Go, Ruby (via rbenv), and more
- **AI/ML stack** — PyTorch, TensorFlow, Jupyter notebooks, Ollama for local LLM inference
- **Zero-conflict isolation** — version managers and virtual environments prevent global dependency collisions
- **System utilities** — git, curl, wget, jq, tree, htop, tmux, and essential CLI tools
- **Homebrew bootstrap** — automatic Homebrew installation and configuration on macOS and Linux
- **Branded output** — timestamped, color-coded terminal logs for full operational clarity

### Uninstaller (`omega-dev-machine-uninstall.sh`)

- **Safe rollback** — removes only components installed by Omega Dev Machine
- **System-safe** — never touches macOS system files, protected directories, or OS-level components
- **Selective removal** — choose which modules to uninstall or remove everything at once
- **Pre-flight checks** — validates the environment before making any changes
- **Dry-run mode** — preview what will be removed without actually deleting anything
- **Detailed logging** — every action is logged with timestamps for auditability

---

## Requirements

| Requirement | Details |
|---|---|
| **OS** | macOS 12+, Ubuntu 20.04+, Debian 11+, Fedora 36+, or WSL 2 |
| **Shell** | Bash 4.0+ or Zsh 5.0+ |
| **Privileges** | Standard user with `sudo` access |
| **Disk Space** | Minimum 10 GB free (20 GB recommended for full AI/ML stack) |
| **Network** | Active internet connection required during installation |

---

## Installation

### Quick Start

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/omega-dev-machine.git
cd omega-dev-machine

# Make the installer executable
chmod +x omega-dev-machine.sh

# Run the installer
./omega-dev-machine.sh
Step-by-Step
Clone this repository to your local machine:
Bash


Copy
git clone https://github.com/YOUR_USERNAME/omega-dev-machine.git
cd omega-dev-machine
Review the script before running (always a good practice):
Bash


Copy
less omega-dev-machine.sh
Set execute permissions:
Bash


Copy
chmod +x omega-dev-machine.sh
Run the installer:
Bash


Copy
./omega-dev-machine.sh
Restart your terminal (or source your profile) to activate all new paths:
Bash


Copy
source ~/.bashrc   # or source ~/.zshrc
Note: The installer will prompt for sudo only when system-level packages require elevated privileges. All user-space tools install without root.
Usage
Verifying the Installation
After installation completes, verify key components:
Bash


Copy
# Check Node.js
node --version && npm --version

# Check Python
python3 --version && pip3 --version

# Check Rust
rustc --version && cargo --version

# Check Go
go version

# Check AI/ML tools
jupyter --version
ollama --version
Running the Installer Again
The installer is fully idempotent. If you add new tools to the script or want to ensure everything is current:
Bash


Copy
./omega-dev-machine.sh
Already-installed components will be detected and skipped automatically.
Environment Isolation
Omega Dev Machine sets up version managers so you can run multiple versions side by side:
Bash


Copy
# Switch Node.js versions
nvm install 20
nvm use 20

# Create a Python virtual environment
python3 -m venv .venv
source .venv/bin/activate

# Switch Ruby versions
rbenv install 3.3.0
rbenv local 3.3.0
Uninstallation
Full Removal
Bash


Copy
# Make the uninstaller executable
chmod +x omega-dev-machine-uninstall.sh

# Run the uninstaller
./omega-dev-machine-uninstall.sh
Dry Run (Preview Only)
See exactly what will be removed without deleting anything:
Bash


Copy
./omega-dev-machine-uninstall.sh --dry-run
Post-Uninstall
After uninstallation, restart your terminal or source your shell profile:
Bash


Copy
source ~/.bashrc   # or source ~/.zshrc
Important: The uninstaller removes only what Omega Dev Machine installed. Your personal projects, documents, SSH keys, and system configuration remain untouched.
Safety Notes
Read this section before running either script.
Installer Safety
Non-destructive — the installer never overwrites existing configurations without backup
Idempotent — running the installer multiple times produces the same result; no duplicate installations
No system mutation — core OS files and protected system directories are never modified
Transparent logging — every action is printed to the terminal with timestamps so you can audit in real time
Graceful failure — if a component fails to install, the script logs the error and continues with remaining components
Uninstaller Safety
System-safe by design — the uninstaller explicitly excludes macOS system components, /System, /usr/bin, and other protected paths
Scoped removal — only components traceable to Omega Dev Machine are removed
Dry-run first — always run with --dry-run before a full uninstall to review the removal plan
No cascading deletes — removing one component never triggers removal of unrelated tools
Backup recommendation — while the uninstaller is safe, creating a Time Machine backup before uninstallation is always good practice
General Best Practices
Review before running — always read scripts before executing them, especially with sudo
Back up first — use Time Machine or your preferred backup tool before major system changes
Test in isolation — if possible, test on a VM or secondary machine first
Check logs — both scripts produce detailed logs; review them if anything seems unexpected
Report issues — open a GitHub Issue if you encounter unexpected behavior
File Structure
Code


Copy
omega-dev-machine/
├── omega-dev-machine.sh            # Main installer script
├── omega-dev-machine-uninstall.sh  # Companion uninstaller script
├── README.md                       # This file
└── LICENSE                         # Proprietary license