#!/bin/bash
# Add a fact or episode to memory
# Usage: ./add-memory.sh [type] [content]
# Types: fact, episode, orientation

BASE_DIR="${PERSISTENT_ID_DIR:-$HOME/.my-ai}"
TYPE="${1:?Usage: add-memory.sh [fact|episode|orientation] \"content\"}"
CONTENT="${2:?Please provide content}"
DATE=$(date +%Y-%m-%d)
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)

case "$TYPE" in
    fact)
        # Append to semantic memory
        python3 -c "
import json, sys
mem_path = sys.argv[1]
content = sys.argv[2]
timestamp = sys.argv[3]
with open(mem_path, 'r') as f:
    data = json.load(f)
data['facts'].append({'content': content, 'added': timestamp})
data['last_updated'] = timestamp
with open(mem_path, 'w') as f:
    json.dump(data, f, indent=2)
print('Added fact to semantic memory')
" "$BASE_DIR/memory/semantic.json" "$CONTENT" "$TIMESTAMP"
        ;;
    episode)
        # Append to today's episode file
        EPISODE_FILE="$BASE_DIR/memory/episodes/$DATE.md"
        if [ ! -f "$EPISODE_FILE" ]; then
            echo "# $DATE" > "$EPISODE_FILE"
            echo "" >> "$EPISODE_FILE"
        fi
        echo "**$TIMESTAMP**: $CONTENT" >> "$EPISODE_FILE"
        echo "" >> "$EPISODE_FILE"
        echo "Added episode to $DATE"
        ;;
    orientation)
        # Append to orientation
        echo "" >> "$BASE_DIR/orientation.md"
        echo "$CONTENT" >> "$BASE_DIR/orientation.md"
        echo "" >> "$BASE_DIR/orientation.md"
        echo "---" >> "$BASE_DIR/orientation.md"
        echo "Added orientation fragment"
        ;;
    *)
        echo "Unknown type: $TYPE"
        echo "Usage: add-memory.sh [fact|episode|orientation] \"content\""
        exit 1
        ;;
esac
