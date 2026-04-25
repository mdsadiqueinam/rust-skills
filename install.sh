#!/bin/bash

# Multi-Agent Rust Skills Installer
# Supports: Gemini CLI, Claude Code, and OpenCode
# Usage: curl -fsSL https://raw.githubusercontent.com/mdsadiqueinam/rust-skills/main/install.sh | bash

set -e

REPO_URL="https://github.com/mdsadiqueinam/rust-skills.git"
TEMP_DIR=$(mktemp -d)

# Colors for better UI
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Starting Rust Skills Multi-Agent Installer...${NC}"

# --- 1. Detect Tools ---
TOOLS=()
command -v gemini &> /dev/null && TOOLS+=("Gemini CLI")
command -v claude &> /dev/null && TOOLS+=("Claude Code")
command -v opencode &> /dev/null && TOOLS+=("OpenCode")

if [ ${#TOOLS[@]} -eq 0 ]; then
    echo -e "${RED}❌ Error: No supported AI agents (gemini, claude, opencode) found in PATH.${NC}"
    exit 1
fi

# --- 2. Interactive Selection: Tools ---
echo -e "\n${YELLOW}Which AI agents do you want to install for?${NC}"
SELECTED_TOOLS=()
for i in "${!TOOLS[@]}"; do
    echo "[$i] ${TOOLS[$i]}"
done
echo "[A] All detected"

read -p "Selection (e.g., 0 2 or A): " TOOL_CHOICE

if [[ "$TOOL_CHOICE" =~ [Aa] ]]; then
    SELECTED_TOOLS=("${TOOLS[@]}")
else
    for idx in $TOOL_CHOICE; do
        SELECTED_TOOLS+=("${TOOLS[$idx]}")
    done
fi

# --- 3. Interactive Selection: Scope ---
echo -e "\n${YELLOW}Choose installation scope:${NC}"
echo "[1] Global (User-wide configuration)"
echo "[2] Project (Current directory only)"
read -p "Select [1-2] (default: 1): " SCOPE_CHOICE

SCOPE_TYPE="global"
[ "$SCOPE_CHOICE" == "2" ] && SCOPE_TYPE="project"

# --- 4. Fetch Skills ---
echo -e "\n${BLUE}📂 Fetching skills from GitHub...${NC}"
git clone --depth 1 "$REPO_URL" "$TEMP_DIR" > /dev/null 2>&1
cd "$TEMP_DIR"

SKILLS=("rust" "async-rust" "clippy-lint-remediation" "error-handling" "metaprogramming-macros" "ownership-borrowing" "rust-design-patterns" "serde-serialization" "testing-and-benchmarking" "unsafe-rust")

# --- 5. Installation Logic ---

install_for_gemini() {
    echo -e "${BLUE}📦 Installing for Gemini CLI...${NC}"
    # Find packager
    SC_PATH=$(gemini skills list --all | grep -A 1 "skill-creator" | grep "Location:" | awk '{print $2}')
    if [ -n "$SC_PATH" ]; then
        PACKAGER="$(dirname "$SC_PATH")/scripts/package_skill.cjs"
        mkdir -p dist
        G_SCOPE="user"
        [ "$SCOPE_TYPE" == "project" ] && G_SCOPE="workspace"
        
        for s in "${SKILLS[@]}"; do
            [ -d "$s" ] || continue
            node "$PACKAGER" "$s" ./dist > /dev/null 2>&1
            gemini skills install "./dist/$s.skill" --scope "$G_SCOPE" --quiet > /dev/null 2>&1
            echo -e "  ${GREEN}✓${NC} $s"
        done
    else
        echo -e "${RED}  ⚠️  Skipping Gemini: skill-creator not found.${NC}"
    fi
}

install_for_dir_based() {
    local agent_name=$1
    local base_dir=$2
    echo -e "${BLUE}📂 Installing for $agent_name...${NC}"
    
    mkdir -p "$base_dir"
    for s in "${SKILLS[@]}"; do
        [ -d "$s" ] || continue
        cp -r "$s" "$base_dir/"
        echo -e "  ${GREEN}✓${NC} $s"
    done
}

for tool in "${SELECTED_TOOLS[@]}"; do
    case "$tool" in
        "Gemini CLI")
            install_for_gemini
            ;;
        "Claude Code")
            DEST="$HOME/.claude/skills"
            [ "$SCOPE_TYPE" == "project" ] && DEST=".claude/skills"
            install_for_dir_based "Claude Code" "$DEST"
            ;;
        "OpenCode")
            DEST="$HOME/.config/opencode/skills"
            [ "$SCOPE_TYPE" == "project" ] && DEST=".opencode/skills"
            install_for_dir_based "OpenCode" "$DEST"
            ;;
    esac
done

# --- 6. Cleanup ---
rm -rf "$TEMP_DIR"

echo -e "\n${GREEN}✅ Installation Complete!${NC}"
echo -e "🔄 Please reload your agents to see the new skills."
echo -e "   - Gemini: ${YELLOW}/skills reload${NC}"
echo -e "   - OpenCode: ${YELLOW}/init${NC} (if using AGENTS.md)"
echo ""
