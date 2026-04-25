#!/bin/bash

# Rust Skills Installer for Gemini CLI
# Usage: curl -fsSL https://raw.githubusercontent.com/mdsadiqueinam/rust-skills/main/install_all.sh | bash

set -e

REPO_URL="https://github.com/mdsadiqueinam/rust-skills.git"
TEMP_DIR=$(mktemp -d)

echo "🚀 Starting Rust Skills installation..."

# 1. Check for gemini CLI
if ! command -v gemini &> /dev/null; then
    echo "❌ Error: 'gemini' CLI not found. Please install it first."
    exit 1
fi

# 2. Locate the skill-creator packager
# We find where skill-creator is installed by querying gemini
SKILL_CREATOR_PATH=$(gemini skills list --all | grep -A 1 "skill-creator" | grep "Location:" | awk '{print $2}')
if [ -z "$SKILL_CREATOR_PATH" ]; then
    echo "❌ Error: 'skill-creator' built-in skill not found."
    exit 1
fi

PACKAGER_DIR=$(dirname "$SKILL_CREATOR_PATH")
PACKAGER="$PACKAGER_DIR/scripts/package_skill.cjs"

if [ ! -f "$PACKAGER" ]; then
    echo "❌ Error: Packager script not found at $PACKAGER"
    exit 1
fi

# 3. Clone the repository
echo "📂 Cloning repository to $TEMP_DIR..."
git clone --depth 1 "$REPO_URL" "$TEMP_DIR" > /dev/null 2>&1

cd "$TEMP_DIR"

# 4. Define skills to install
SKILLS=(
    "rust"
    "async-rust"
    "clippy-lint-remediation"
    "error-handling"
    "metaprogramming-macros"
    "ownership-borrowing"
    "rust-design-patterns"
    "serde-serialization"
    "testing-and-benchmarking"
    "unsafe-rust"
)

mkdir -p dist

# 5. Package and Install
echo "📦 Packaging and installing skills..."
for skill in "${SKILLS[@]}"; do
    if [ -d "$skill" ]; then
        echo "  -> $skill"
        node "$PACKAGER" "$skill" ./dist > /dev/null 2>&1
        gemini skills install "./dist/$skill.skill" --scope user --quiet > /dev/null 2>&1
    else
        echo "  ⚠️  Warning: Skill directory '$skill' not found, skipping."
    fi
done

# 6. Cleanup
echo "🧹 Cleaning up..."
rm -rf "$TEMP_DIR"

echo ""
echo "✅ Installation Complete!"
echo "✨ All Rust skills have been installed to your user scope."
echo "🔄 PLEASE RUN: /skills reload (in your active Gemini CLI session)"
echo ""
