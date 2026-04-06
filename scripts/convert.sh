#!/usr/bin/env bash
# Pharma Agents — Multi-Tool Format Converter
# Converts source .md agent files into tool-specific formats
# Usage: ./scripts/convert.sh [--tool <name>] [--parallel] [--jobs N]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
INTEGRATIONS_DIR="$PROJECT_DIR/integrations"

# Division directories (source of truth)
DIVISIONS=(
    "drug-discovery"
    "regulatory-compliance"
    "clinical-operations"
    "commercial-market-access"
)

# Supported tools
TOOLS=(
    "claude-code"
    "github-copilot"
    "cursor"
    "aider"
    "windsurf"
    "openclaw"
    "opencode"
    "antigravity"
)

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Parse arguments
TARGET_TOOL="all"
PARALLEL=false
JOBS=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --tool) TARGET_TOOL="$2"; shift 2 ;;
        --parallel) PARALLEL=true; shift ;;
        --jobs) JOBS="$2"; shift 2 ;;
        --all) TARGET_TOOL="all"; shift ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

# Collect all agent files
collect_agents() {
    local agents=()
    for div in "${DIVISIONS[@]}"; do
        local dir="$PROJECT_DIR/$div"
        if [[ -d "$dir" ]]; then
            while IFS= read -r -d '' file; do
                agents+=("$file")
            done < <(find "$dir" -name "*.md" -print0 2>/dev/null)
        fi
    done
    printf '%s\n' "${agents[@]}"
}

# Extract frontmatter field
extract_field() {
    local file="$1"
    local field="$2"
    awk "/^$field:/ { sub(/^$field:[[:space:]]*/, \"\"); print; exit }" "$file"
}

# Extract body (everything after frontmatter)
extract_body() {
    local file="$1"
    awk 'BEGIN{p=0} /^---$/{p++; next} p>=2{print}' "$file"
}

# Slug from name (e.g., "Computational Chemist" -> "computational-chemist")
name_to_slug() {
    echo "$1" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd '[:alnum:]-'
}

# --- Tool Converters ---

convert_claude_code() {
    local outdir="$INTEGRATIONS_DIR/claude-code/agents"
    mkdir -p "$outdir"

    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local basename
        basename=$(basename "$file")
        cp "$file" "$outdir/$basename"
    done < <(collect_agents)

    echo -e "${GREEN}✓${NC} Claude Code — agents copied to integrations/claude-code/agents/"
}

convert_github_copilot() {
    local outdir="$INTEGRATIONS_DIR/github-copilot/agents"
    mkdir -p "$outdir"

    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local basename
        basename=$(basename "$file")
        cp "$file" "$outdir/$basename"
    done < <(collect_agents)

    echo -e "${GREEN}✓${NC} GitHub Copilot — agents copied to integrations/github-copilot/agents/"
}

convert_cursor() {
    local outdir="$INTEGRATIONS_DIR/cursor/rules"
    mkdir -p "$outdir"

    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local name
        name=$(extract_field "$file" "name")
        local slug
        slug=$(name_to_slug "$name")
        local body
        body=$(extract_body "$file")
        local description
        description=$(extract_field "$file" "description")

        # Write .mdc rule file
        cat > "$outdir/pharma-$slug.mdc" << MDC_EOF
---
description: $description
globs:
alwaysApply: false
---

$body
MDC_EOF
    done < <(collect_agents)

    echo -e "${GREEN}✓${NC} Cursor — .mdc rules written to integrations/cursor/rules/"
}

convert_aider() {
    local outfile="$INTEGRATIONS_DIR/aider/CONVENTIONS.md"
    mkdir -p "$(dirname "$outfile")"

    {
        echo "# Pharma Agents — Coding Conventions"
        echo ""
        echo "## Overview"
        echo "This file aggregates all pharma agent specialists for Aider."
        echo ""
        echo "---"
        echo ""

        while IFS= read -r file; do
            [[ -z "$file" ]] && continue
            local name
            name=$(extract_field "$file" "name")
            local emoji
            emoji=$(extract_field "$file" "emoji")
            echo "## $emoji $name"
            echo ""
            extract_body "$file"
            echo ""
            echo "---"
            echo ""
        done < <(collect_agents)
    } > "$outfile"

    echo -e "${GREEN}✓${NC} Aider — CONVENTIONS.md written to integrations/aider/"
}

convert_windsurf() {
    local outfile="$INTEGRATIONS_DIR/windsurf/.windsurfrules"
    mkdir -p "$(dirname "$outfile")"

    {
        echo "# Pharma Agents"
        echo ""
        echo "The following specialized pharma agents are available. Reference them by name when needed."
        echo ""

        while IFS= read -r file; do
            [[ -z "$file" ]] && continue
            local name
            name=$(extract_field "$file" "name")
            local emoji
            emoji=$(extract_field "$file" "emoji")
            local description
            description=$(extract_field "$file" "description")
            echo "### $emoji $name"
            echo "$description"
            echo ""
        done < <(collect_agents)
    } > "$outfile"

    echo -e "${GREEN}✓${NC} Windsurf — .windsurfrules written to integrations/windsurf/"
}

convert_openclaw() {
    local outdir="$INTEGRATIONS_DIR/openclaw/pharma-agents"
    mkdir -p "$outdir"

    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local name
        name=$(extract_field "$file" "name")
        local slug
        slug=$(name_to_slug "$name")
        local emoji
        emoji=$(extract_field "$file" "emoji")
        local vibe
        vibe=$(extract_field "$file" "vibe")
        local color
        color=$(extract_field "$file" "color")

        local agent_dir="$outdir/$slug"
        mkdir -p "$agent_dir"

        # Split body into identity (first 3 sections) and soul (rest)
        local body
        body=$(extract_body "$file")

        # SOUL.md — operations sections
        local soul_sections
        soul_sections=$(echo "$body" | awk '/^## 🎯 Your Core Mission/,0')

        # IDENTITY.md — persona sections
        local identity_sections
        identity_sections=$(echo "$body" | awk 'BEGIN{p=1} /^## 🎯 Your Core Mission/{p=0} p{print}')

        cat > "$agent_dir/SOUL.md" << SOUL_EOF
# $name

$soul_sections
SOUL_EOF

        cat > "$agent_dir/IDENTITY.md" << ID_EOF
# $name

$identity_sections
ID_EOF

        cat > "$agent_dir/AGENTS.md" << AGENTS_EOF
---
name: $name
emoji: $emoji
color: $color
---

# $name

$vibe
AGENTS_EOF

        # Template files
        touch "$agent_dir/HEARTBEAT.md"
        touch "$agent_dir/TOOLS.md"
        touch "$agent_dir/USER.md"

    done < <(collect_agents)

    echo -e "${GREEN}✓${NC} OpenClaw — workspaces written to integrations/openclaw/pharma-agents/"
}

convert_opencode() {
    local outdir="$INTEGRATIONS_DIR/opencode/agents"
    mkdir -p "$outdir"

    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local basename
        basename=$(basename "$file")
        cp "$file" "$outdir/$basename"
    done < <(collect_agents)

    echo -e "${GREEN}✓${NC} OpenCode — agents copied to integrations/opencode/agents/"
}

convert_antigravity() {
    local outdir="$INTEGRATIONS_DIR/antigravity/skills"
    mkdir -p "$outdir"

    while IFS= read -r file; do
        [[ -z "$file" ]] && continue
        local name
        name=$(extract_field "$file" "name")
        local slug
        slug=$(name_to_slug "$name")
        local body
        body=$(extract_body "$file")
        local description
        description=$(extract_field "$file" "description")

        local skill_dir="$outdir/agency-$slug"
        mkdir -p "$skill_dir"

        cat > "$skill_dir/SKILL.md" << SKILL_EOF
---
name: $name
description: $description
---

$body
SKILL_EOF

    done < <(collect_agents)

    echo -e "${GREEN}✓${NC} Antigravity — skills written to integrations/antigravity/skills/"
}

# --- Main ---

convert_tool() {
    local tool="$1"
    case "$tool" in
        claude-code) convert_claude_code ;;
        github-copilot) convert_github_copilot ;;
        cursor) convert_cursor ;;
        aider) convert_aider ;;
        windsurf) convert_windsurf ;;
        openclaw) convert_openclaw ;;
        opencode) convert_opencode ;;
        antigravity) convert_antigravity ;;
        *) echo -e "${YELLOW}Warning:${NC} Unknown tool '$tool', skipping" ;;
    esac
}

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE} Pharma Agents — Format Converter${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

if [[ "$TARGET_TOOL" == "all" ]]; then
    if [[ "$PARALLEL" == true ]]; then
        JOB_COUNT="${JOBS:-$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 4)}"
        for tool in "${TOOLS[@]}"; do
            convert_tool "$tool" &
        done
        wait
    else
        for tool in "${TOOLS[@]}"; do
            convert_tool "$tool"
        done
    fi
else
    convert_tool "$TARGET_TOOL"
fi

echo ""
echo -e "${GREEN}Conversion complete.${NC} Files are in integrations/"
echo ""
