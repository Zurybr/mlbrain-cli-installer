#!/bin/bash
# MLBrain Installer - Similar to bun install
# Usage: curl -fsSL https://raw.githubusercontent.com/Zurybr/mlbrain/master/install.sh | bash

set -e

echo "Installing MLBrain CLI..."

# Clone repo
echo "Cloning repository..."
git clone --depth 1 https://github.com/Zurybr/mlbrain.git /tmp/mlbrain-install

cd /tmp/mlbrain-install

# Install
echo "Installing..."
pip install --break-system-packages -e .

# Verify
echo ""
mlbrain --version

echo ""
echo "Installation complete!"
