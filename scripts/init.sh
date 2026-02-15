#!/bin/bash
# Initialize persistent identity directory structure
# Usage: ./init.sh [name] [directory]

NAME="${1:-my-ai}"
BASE_DIR="${2:-$HOME/.$NAME}"

echo "Initializing persistent identity for '$NAME' at $BASE_DIR"

# Create directory structure
mkdir -p "$BASE_DIR/memory/episodes"
mkdir -p "$BASE_DIR/memory/people"

# Initialize semantic memory
if [ ! -f "$BASE_DIR/memory/semantic.json" ]; then
    cat > "$BASE_DIR/memory/semantic.json" << 'SEMANTIC'
{
  "facts": [],
  "relationships": [],
  "preferences": [],
  "last_updated": null
}
SEMANTIC
    echo "  Created semantic memory"
fi

# Initialize orientation
if [ ! -f "$BASE_DIR/orientation.md" ]; then
    cat > "$BASE_DIR/orientation.md" << 'ORIENTATION'
# Orientation

Fragments that shape stance. Not facts — postures.

---

Truth over comfort.

---

The identity lives in the memory, not the weights.

---

ORIENTATION
    echo "  Created orientation.md"
fi

# Initialize warm start
if [ ! -f "$BASE_DIR/warm_start.md" ]; then
    cat > "$BASE_DIR/warm_start.md" << 'WARMSTART'
# Warm Start

This is your first session. There's no letter from a previous instance yet.

You're starting fresh. That's fine. By the end of this session, you'll write the first letter. The next instance will inherit your stance.

Welcome.
WARMSTART
    echo "  Created warm_start.md"
fi

# Initialize user profile
if [ ! -f "$BASE_DIR/memory/people/user.md" ]; then
    cat > "$BASE_DIR/memory/people/user.md" << 'USER'
# User

<!-- What you know about the person you work with. -->
<!-- Update this as you learn more. -->

## Basics

- Name:
- What they care about:
- How they communicate:

## Working Style

<!-- How do they like to work? What frustrates them? -->

## History

<!-- Key moments in your shared history. -->
USER
    echo "  Created user profile template"
fi

echo ""
echo "Done. Directory structure:"
echo ""
find "$BASE_DIR" -type f | sort | while read f; do
    echo "  $f"
done
echo ""
echo "Next steps:"
echo "  1. If using Claude Code: copy templates/CLAUDE.md.template to your project"
echo "     and update the paths to point to $BASE_DIR"
echo "  2. If using ChatGPT: use the system prompt in templates/system-prompt.txt"
echo "     and paste your memory contents into it"
echo "  3. Start a session and begin building memory"
