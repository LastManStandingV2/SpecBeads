#!/usr/bin/env bash
#
# SpecBeads Installer
# Installs SpecBeads commands and scripts to your project
#
# Usage: ./install.sh /path/to/your/project
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo "🌉 SpecBeads Installer"
echo "======================"
echo ""

# Get script directory (where SpecBeads is)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Check for target directory argument
if [ $# -eq 0 ]; then
    echo -e "${RED}❌ Error: No target directory specified${NC}"
    echo ""
    echo "Usage: $0 /path/to/your/project"
    echo ""
    echo "Example:"
    echo "  $0 ~/Development/my-project"
    echo ""
    exit 1
fi

TARGET_DIR="$1"

# Validate target directory
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${RED}❌ Error: Target directory does not exist: $TARGET_DIR${NC}"
    exit 1
fi

# Convert to absolute path
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

echo "📁 Source: $SCRIPT_DIR"
echo "📁 Target: $TARGET_DIR"
echo ""

# Check prerequisites
echo "🔍 Checking prerequisites..."
echo ""

# Check for Spec Kit
if [ -d "$TARGET_DIR/.specify" ]; then
    echo -e "${GREEN}✅ Spec Kit detected (.specify/ exists)${NC}"
else
    echo -e "${YELLOW}⚠️  Spec Kit not detected (.specify/ missing)${NC}"
    echo "   Run from target directory: cd $TARGET_DIR && specify init . --ai claude"
    echo ""
fi

# Check for Claude commands directory
if [ -d "$TARGET_DIR/.claude" ]; then
    echo -e "${GREEN}✅ Claude directory detected (.claude/ exists)${NC}"
else
    echo -e "${YELLOW}⚠️  Claude directory not found${NC}"
    echo "   Creating .claude/commands/..."
    mkdir -p "$TARGET_DIR/.claude/commands"
fi

# Check for Beads
if command -v bd &> /dev/null; then
    BEADS_VERSION=$(bd --version 2>&1)
    echo -e "${GREEN}✅ Beads installed: $BEADS_VERSION${NC}"
else
    echo -e "${YELLOW}⚠️  Beads not installed${NC}"
    echo "   Install: curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash"
fi

echo ""

# Create directories if needed
echo "📂 Creating directories..."
mkdir -p "$TARGET_DIR/.claude/commands"
mkdir -p "$TARGET_DIR/.specify/scripts/bash"
mkdir -p "$TARGET_DIR/.specify/memory"

# Copy commands
echo ""
echo "📋 Installing SpecBeads commands..."

# Validate source files exist
if [ ! -f "$SCRIPT_DIR/.claude/commands/speckit.taskstobeads.md" ]; then
    echo -e "${RED}❌ Error: speckit.taskstobeads.md not found in source${NC}"
    exit 1
fi

if [ ! -f "$SCRIPT_DIR/.claude/commands/speckit.implementwithbeads.md" ]; then
    echo -e "${RED}❌ Error: speckit.implementwithbeads.md not found in source${NC}"
    exit 1
fi

# Copy commands
cp -v "$SCRIPT_DIR/.claude/commands/speckit.taskstobeads.md" "$TARGET_DIR/.claude/commands/"
cp -v "$SCRIPT_DIR/.claude/commands/speckit.implementwithbeads.md" "$TARGET_DIR/.claude/commands/"
echo -e "${GREEN}✅ Commands installed${NC}"

# Copy bash scripts
echo ""
echo "🔧 Installing automation scripts..."

if [ -d "$SCRIPT_DIR/.specify/scripts/bash" ]; then
    shopt -s nullglob
    SCRIPTS=("$SCRIPT_DIR/.specify/scripts/bash/"*.sh)
    if [ ${#SCRIPTS[@]} -gt 0 ]; then
        for script in "${SCRIPTS[@]}"; do
            cp -v "$script" "$TARGET_DIR/.specify/scripts/bash/"
            chmod +x "$TARGET_DIR/.specify/scripts/bash/$(basename "$script")"
        done
        echo -e "${GREEN}✅ Scripts installed (${#SCRIPTS[@]} files)${NC}"
    else
        echo -e "${YELLOW}⚠️  No .sh scripts found to install${NC}"
    fi
else
    echo -e "${YELLOW}⚠️  Scripts directory not found${NC}"
fi

# Copy constitution template (don't overwrite existing)
echo ""
echo "📜 Installing constitution template..."

if [ -f "$TARGET_DIR/.specify/memory/constitution.md" ]; then
    echo -e "${YELLOW}⚠️  constitution.md already exists - skipping${NC}"
    echo "   Template available at: constitution-template.md"
    if [ -f "$SCRIPT_DIR/.specify/memory/constitution-template.md" ]; then
        cp -v "$SCRIPT_DIR/.specify/memory/constitution-template.md" "$TARGET_DIR/.specify/memory/"
    fi
else
    if [ -f "$SCRIPT_DIR/.specify/memory/constitution-template.md" ]; then
        cp "$SCRIPT_DIR/.specify/memory/constitution-template.md" "$TARGET_DIR/.specify/memory/constitution.md"
        echo -e "${GREEN}✅ Constitution template installed as constitution.md${NC}"
    fi
fi

# Summary
echo ""
echo "================================================"
echo -e "${GREEN}✅ SpecBeads installation complete!${NC}"
echo "================================================"
echo ""
echo "Files installed:"
echo "  📋 .claude/commands/speckit.taskstobeads.md"
echo "  📋 .claude/commands/speckit.implementwithbeads.md"

# Count installed scripts dynamically
shopt -s nullglob
INSTALLED_SCRIPTS=("$TARGET_DIR/.specify/scripts/bash/"*.sh)
if [ ${#INSTALLED_SCRIPTS[@]} -gt 0 ]; then
    echo "  🔧 .specify/scripts/bash/*.sh (${#INSTALLED_SCRIPTS[@]} scripts)"
else
    echo "  🔧 .specify/scripts/bash/ (no scripts)"
fi

if [ -f "$TARGET_DIR/.specify/memory/constitution.md" ]; then
    echo "  📜 .specify/memory/constitution.md"
elif [ -f "$TARGET_DIR/.specify/memory/constitution-template.md" ]; then
    echo "  📜 .specify/memory/constitution-template.md"
fi

echo ""
echo "Next steps:"
echo "  1. Restart your AI agent (Claude Code) to load commands"
echo "  2. Initialize Beads if not done: cd $TARGET_DIR && bd init"
echo "  3. Customize .specify/memory/constitution.md for your project"
echo ""
echo "Available commands:"
echo "  /speckit.taskstobeads        - Convert tasks.md ↔ Beads issues"
echo "  /speckit.implementwithbeads  - Implement next task with compliance"
echo ""
echo "🚀 Happy coding!"
echo ""
