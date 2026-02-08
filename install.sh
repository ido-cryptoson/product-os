#!/bin/bash
# Product OS — Remote Install Script
# One-liner install from GitHub.
#
# Usage (from your project directory):
#   bash <(curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/product-os/main/install.sh)

set -e

echo ""
echo "╔══════════════════════════════════════╗"
echo "║      Product OS — Quick Install      ║"
echo "╚══════════════════════════════════════╝"
echo ""

# Check we're in a reasonable directory
if [ "$(pwd)" = "$HOME" ]; then
  echo "⚠️  You're in your home directory."
  echo "   Please cd into your project first:"
  echo "   cd /path/to/your/project && bash <(curl -fsSL ...)"
  exit 1
fi

TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

echo "📦 Downloading Product OS..."
git clone --depth 1 --quiet https://github.com/YOUR_USERNAME/product-os.git "$TEMP_DIR/product-os" 2>/dev/null || {
  echo "❌ Failed to clone repo. Check the URL and try again."
  exit 1
}

echo "⚡ Installing..."
bash "$TEMP_DIR/product-os/setup.sh" "$(pwd)"
