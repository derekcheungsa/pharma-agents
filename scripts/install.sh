#!/usr/bin/env bash
# Pharma Agents — Multi-Tool Installer
# Installs converted agent files into tool-specific directories
# Usage: ./scripts/install.sh [--tool <name>] [--no-interactive] [--parallel]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
INTEGRATIONS_DIR="$PROJECT_DIR/integrations"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

# Parse arguments
TARGET_TOOL="all"
INTERACTIVE=true
PARALLEL=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --tool) TARGET_TOOL="$2"; shift 2 ;;
        --no-interactive) INTERACTIVE=false; shift ;;
        --interactive) INTERACTIVE=true; shift ;;
        --parallel) PARALLEL=true; shift ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

# Detect installed tools
detect_tools() {
    local detected=()
    # Claude Code
    if [[ -d "$HOME/.claude" ]]; then detected+=("claude-code"); fi
    # GitHub Copilot
    if [[ -d "$HOME/.github" ]] || [[ -d "$HOME/.copilot" ]]; then detected+=("github-copilot"); fi
    # Cursor
    if command -v cursor &>/dev/null || [[ -d ".cursor" ]]; then detected+=("cursor"); fi
    # Aider
    if command -v aider &>/dev/null; then detected+=("aider"); fi
    # Windsurf
    if command -v windsurf &>/dev/null || [[ -f ".windsurfrules" ]]; then detected+=("windsurf"); fi
    # OpenClaw
    if [[ -d "$HOME/.openclaw" ]]; then detected+=("openclaw"); fi
    # OpenCode
    if command -v opencode &>/dev/null; then detected+=("opencode"); fi
    # Antigravity
    if [[ -d "$HOME/.gemini/antigravity" ]]; then detected+=("antigravity"); fi
    echo "${detected[*]}"
}

# Install functions
install_claude_code() {
    local src="$INTEGRATIONS_DIR/claude-code/agents"
    local dest="$HOME/.claude/agents"
    mkdir -p "$dest"
    cp -r "$src"/*.md "$dest/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Claude Code — agents installed to ~/.claude/agents/"
}

install_github_copilot() {
    local src="$INTEGRATIONS_DIR/github-copilot/agents"
    mkdir -p "$HOME/.github/agents" "$HOME/.copilot/agents"
    cp -r "$src"/*.md "$HOME/.github/agents/" 2>/dev/null || true
    cp -r "$src"/*.md "$HOME/.copilot/agents/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} GitHub Copilot — agents installed to ~/.github/agents/ and ~/.copilot/agents/"
}

install_cursor() {
    local src="$INTEGRATIONS_DIR/cursor/rules"
    local dest=".cursor/rules"
    mkdir -p "$dest"
    cp -r "$src"/*.mdc "$dest/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Cursor — rules installed to .cursor/rules/"
}

install_aider() {
    local src="$INTEGRATIONS_DIR/aider/CONVENTIONS.md"
    cp "$src" "./CONVENTIONS.md" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Aider — CONVENTIONS.md installed to ./CONVENTIONS.md"
}

install_windsurf() {
    local src="$INTEGRATIONS_DIR/windsurf/.windsurfrules"
    cp "$src" "./.windsurfrules" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Windsurf — .windsurfrules installed to ./.windsurfrules"
}

install_openclaw() {
    local src="$INTEGRATIONS_DIR/openclaw/pharma-agents"
    local dest="$HOME/.openclaw/pharma-agents"
    mkdir -p "$dest"
    cp -r "$src"/* "$dest/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} OpenClaw — workspaces installed to ~/.openclaw/pharma-agents/"
}

install_opencode() {
    local src="$INTEGRATIONS_DIR/opencode/agents"
    local dest=".opencode/agents"
    mkdir -p "$dest"
    cp -r "$src"/*.md "$dest/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} OpenCode — agents installed to .opencode/agents/"
}

install_antigravity() {
    local src="$INTEGRATIONS_DIR/antigravity/skills"
    local dest="$HOME/.gemini/antigravity/skills"
    mkdir -p "$dest"
    cp -r "$src"/* "$dest/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Antigravity — skills installed to ~/.gemini/antigravity/skills/"
}

install_tool() {
    local tool="$1"
    case "$tool" in
        claude-code) install_claude_code ;;
        github-copilot) install_github_copilot ;;
        cursor) install_cursor ;;
        aider) install_aider ;;
        windsurf) install_windsurf ;;
        openclaw) install_openclaw ;;
        opencode) install_opencode ;;
        antigravity) install_antigravity ;;
        *) echo -e "${YELLOW}Warning:${NC} Unknown tool '$tool', skipping" ;;
    esac
}

ALL_TOOLS=("claude-code" "github-copilot" "cursor" "aider" "windsurf" "openclaw" "opencode" "antigravity")
TOOL_NAMES=("Claude Code" "GitHub Copilot" "Cursor" "Aider" "Windsurf" "OpenClaw" "OpenCode" "Antigravity")
TOOL_LOCATIONS=(
    "~/.claude/agents/"
    "~/.github/agents/ + ~/.copilot/agents/"
    ".cursor/rules/"
    "./CONVENTIONS.md"
    "./.windsurfrules"
    "~/.openclaw/pharma-agents/"
    ".opencode/agents/"
    "~/.gemini/antigravity/skills/"
)

# Check if conversions exist
check_conversions() {
    if [[ ! -d "$INTEGRATIONS_DIR" ]] || [[ -z "$(ls -A "$INTEGRATIONS_DIR" 2>/dev/null | grep -v README)" ]]; then
        echo -e "${YELLOW}No integration files found. Run ./scripts/convert.sh first.${NC}"
        echo ""
        exit 1
    fi
}

# Interactive selection
interactive_select() {
    local detected
    detected=$(detect_tools)
    local detected_arr=($detected)

    echo ""
    echo "  +------------------------------------------------+"
    echo "  |   Pharma Agents — Tool Installer               |"
    echo "  +------------------------------------------------+"
    echo ""
    echo "  System scan: [*] = detected on this machine"
    echo ""

    local selected=()
    for i in "${!ALL_TOOLS[@]}"; do
        local tool="${ALL_TOOLS[$i]}"
        local detected_flag=" "
        for d in "${detected_arr[@]}"; do
            if [[ "$d" == "$tool" ]]; then
                detected_flag="*"
                break
            fi
        done
        if [[ "$detected_flag" == "*" ]]; then
            selected+=("$i")
        fi
        local num=$((i + 1))
        printf "  [%s] %2d)  [%s]  %-16s %s\n" \
            "$(if [[ "$detected_flag" == "*" ]]; then echo 'x'; else echo ' '; fi)" \
            "$num" "$detected_flag" "${TOOL_NAMES[$i]}" "${TOOL_LOCATIONS[$i]}"
    done

    echo ""
    echo "  [1-8] toggle   [a] all   [n] none   [d] detected"
    echo "  [Enter] install   [q] quit"
    echo ""

    while true; do
        read -r -p "  > " choice
        case "$choice" in
            q|Q) echo "Aborted."; exit 0 ;;
            a|A) selected=($(seq 0 $((${#ALL_TOOLS[@]} - 1)))); break ;;
            n|N) selected=(); break ;;
            d|D) selected=(); for i in "${!ALL_TOOLS[@]}"; do for d in "${detected_arr[@]}"; do [[ "${ALL_TOOLS[$i]}" == "$d" ]] && selected+=("$i"); done; done; break ;;
            "") break ;;
            [1-8])
                local idx=$((choice - 1))
                local found=false
                local new_selected=()
                for s in "${selected[@]}"; do
                    if [[ "$s" == "$idx" ]]; then
                        found=true
                    else
                        new_selected+=("$s")
                    fi
                done
                if [[ "$found" == false ]]; then
                    new_selected+=("$idx")
                fi
                selected=("${new_selected[@]}")
                ;;
            *) echo "  Invalid choice" ;;
        esac
    done

    SELECTED_TOOLS=()
    for idx in "${selected[@]}"; do
        SELECTED_TOOLS+=("${ALL_TOOLS[$idx]}")
    done
}

# --- Main ---

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE} Pharma Agents — Installer${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

check_conversions

SELECTED_TOOLS=()

if [[ "$INTERACTIVE" == true ]] && [[ "$TARGET_TOOL" == "all" ]]; then
    interactive_select
else
    if [[ "$TARGET_TOOL" == "all" ]]; then
        SELECTED_TOOLS=("${ALL_TOOLS[@]}")
    else
        SELECTED_TOOLS=("$TARGET_TOOL")
    fi
fi

if [[ ${#SELECTED_TOOLS[@]} -eq 0 ]]; then
    echo -e "${YELLOW}No tools selected.${NC}"
    exit 0
fi

echo ""
echo -e "${CYAN}Installing ${#SELECTED_TOOLS[@]} tool(s)...${NC}"
echo ""

if [[ "$PARALLEL" == true ]]; then
    for tool in "${SELECTED_TOOLS[@]}"; do
        install_tool "$tool" &
    done
    wait
else
    for tool in "${SELECTED_TOOLS[@]}"; do
        install_tool "$tool"
    done
fi

echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "Activate agents by referencing them in your tool sessions."
echo "Example: 'Use the Computational Chemist agent to design a QSAR model'"
echo ""
