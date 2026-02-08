#!/bin/bash
# Product OS — Setup Script
# Installs the framework into your project directory.
#
# Usage:
#   cd /path/to/your/project
#   bash /path/to/product-os/setup.sh
#
# Or specify a target:
#   bash /path/to/product-os/setup.sh /path/to/your/project

set -e

TARGET="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FRAMEWORK_DIR="$SCRIPT_DIR/framework"

echo ""
echo "╔══════════════════════════════════════╗"
echo "║      Product OS — Setup              ║"
echo "║      AI-powered dev workflow         ║"
echo "╚══════════════════════════════════════╝"
echo ""

if [ ! -d "$TARGET" ]; then
  echo "❌ Directory '$TARGET' does not exist."
  exit 1
fi

if [ ! -d "$FRAMEWORK_DIR" ]; then
  echo "❌ Framework directory not found. Make sure you're running this from the product-os repo."
  exit 1
fi

TARGET="$(cd "$TARGET" && pwd)"
echo "📁 Installing into: $TARGET"
echo ""

# --- Skills ---
echo "⚡ Installing slash commands..."
mkdir -p "$TARGET/.claude/skills"
for skill in create verify dev test status; do
  if [ -d "$TARGET/.claude/skills/$skill" ]; then
    echo "   ⏭  /$skill already exists — skipping"
  else
    cp -r "$FRAMEWORK_DIR/.claude/skills/$skill" "$TARGET/.claude/skills/$skill"
    echo "   ✅ /$skill"
  fi
done

# --- Hooks ---
if [ ! -f "$TARGET/.claude/settings.json" ]; then
  cp "$FRAMEWORK_DIR/.claude/settings.json" "$TARGET/.claude/settings.json"
  echo "   ✅ .claude/settings.json (hooks)"
else
  echo "   ⏭  .claude/settings.json exists — skipping"
fi

# --- Docs ---
echo ""
echo "📁 Creating docs directories..."
for dir in prds reviews status; do
  mkdir -p "$TARGET/docs/$dir"
  touch "$TARGET/docs/$dir/.gitkeep"
  echo "   ✅ docs/$dir/"
done

# --- CLAUDE.md ---
echo ""
if [ ! -f "$TARGET/CLAUDE.md" ]; then
  cp "$FRAMEWORK_DIR/CLAUDE.md" "$TARGET/CLAUDE.md"
  echo "📋 Created CLAUDE.md template"
  echo "   ⚠️  IMPORTANT: Edit CLAUDE.md to match YOUR project!"
else
  echo "📋 CLAUDE.md already exists — not overwriting"
  echo "   💡 Consider adding the 'Product OS Workflow' section from the template"
fi

echo ""
echo "══════════════════════════════════════"
echo ""
echo "✅ Product OS installed!"
echo ""
echo "Next steps:"
echo "  1. Edit CLAUDE.md with your project's standards"
echo "  2. Open Claude Code: claude"
echo "  3. Type /create to start your first PRD"
echo ""
echo "Commands:"
echo "  /create  — Generate a PRD from an idea"
echo "  /verify  — Multi-perspective review"
echo "  /dev     — Build task-by-task from PRD"
echo "  /test    — Run tests & validate"
echo "  /status  — Project dashboard"
echo ""
