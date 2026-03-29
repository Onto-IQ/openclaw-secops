#!/bin/bash
# X-Spy: BlackShark Monitor Script v5
# Checks for new posts from @blackshark0x using agent-browser

# Configuration
TARGET="blackshark0x"
STATE_FILE="/root/.openclaw/workspace/x-affiliate/.blackshark-last-check"
LOG_FILE="/root/.openclaw/workspace/x-affiliate/logs/x-spy-blackshark.log"
SESSION_NAME="blackshark-monitor"

# Ensure log directory exists
mkdir -p "$(dirname "$LOG_FILE")"

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "=== Starting X-Spy check for @$TARGET ==="

# Initialize state file if needed
if [ ! -f "$STATE_FILE" ]; then
    log "First run - initializing state file"
    echo "" > "$STATE_FILE"
fi

# Cleanup any existing session first
agent-browser --session "$SESSION_NAME" close 2>/dev/null || true

# Create temp file for output
TEMP_FILE=$(mktemp)
TEMP_JSON=$(mktemp)

cd /root/.openclaw/workspace/x-affiliate

# Fetch posts using agent-browser with named session
log "Fetching posts from @$TARGET..."

if ! agent-browser --session "$SESSION_NAME" open "https://x.com/$TARGET" 2>&1 | tee -a "$LOG_FILE"; then
    log "ERROR: Failed to open browser"
    rm -f "$TEMP_FILE" "$TEMP_JSON"
    exit 1
fi

# Wait for page to load
sleep 3

# Extract posts using eval with --stdin for complex JS
agent-browser --session "$SESSION_NAME" eval --stdin > "$TEMP_FILE" 2>&1 <<'EVALEOF'
const posts = Array.from(document.querySelectorAll("article[data-testid='tweet']")).slice(0, 3).map((post) => {
  const textEl = post.querySelector("[data-testid='tweetText']");
  const text = textEl ? textEl.innerText : "";
  const timeEl = post.querySelector("time");
  const time = timeEl ? timeEl.getAttribute("datetime") : "";
  const likes = post.querySelector("[data-testid='like']")?.innerText || "0";
  const replies = post.querySelector("[data-testid='reply']")?.innerText || "0";
  const reposts = post.querySelector("[data-testid='retweet']")?.innerText || "0";
  const linkEl = timeEl?.closest("a");
  const href = linkEl ? linkEl.href : "";
  const tweetId = href.split("/").pop() || "";
  const url = tweetId ? `https://x.com/blackshark0x/status/${tweetId}` : "";
  return { text: text.slice(0, 500), time, likes, replies, reposts, url };
});
JSON.stringify(posts, null, 2);
EVALEOF

# Close the browser session
agent-browser --session "$SESSION_NAME" close 2>/dev/null || true

# Clean up ANSI codes
CLEAN_OUTPUT=$(cat "$TEMP_FILE" | sed 's/\x1b\[[0-9;]*m//g')

# The output is a quoted JSON string with escaped newlines
# Extract content between first " and last " and unescape
POSTS_JSON=$(echo "$CLEAN_OUTPUT" | python3 -c "
import sys
import json
data = sys.stdin.read().strip()
# Remove surrounding quotes if present
if data.startswith('\"') and data.endswith('\"'):
    data = data[1:-1]
# Unescape the string
try:
    data = json.loads('\"' + data.replace('\"', '\\\"') + '\"')
except:
    pass
print(data)
" 2>/dev/null || echo "$CLEAN_OUTPUT" | sed 's/^"//;s/"$//' | sed 's/\\"/"/g' | sed 's/\\n/\n/g')

# Save to temp file for jq validation
echo "$POSTS_JSON" > "$TEMP_JSON"

# Clean up temp files
rm -f "$TEMP_FILE"

# Validate JSON
if ! jq -e '.[0]' "$TEMP_JSON" >/dev/null 2>&1; then
    log "ERROR: Could not parse valid JSON"
    log "Raw output preview: ${CLEAN_OUTPUT:0:300}"
    rm -f "$TEMP_JSON"
    exit 1
fi

log "Successfully parsed posts JSON"

# Get the most recent post
LATEST_TIME=$(jq -r '.[0].time // empty' "$TEMP_JSON")
LATEST_TEXT=$(jq -r '.[0].text // empty' "$TEMP_JSON" | head -c 100)

if [ -z "$LATEST_TIME" ] || [ "$LATEST_TIME" = "null" ]; then
    log "WARNING: Could not extract post time"
    rm -f "$TEMP_JSON"
    exit 1
fi

log "Latest post time: $LATEST_TIME"
log "Preview: ${LATEST_TEXT:0:80}..."

# Read last known post
LAST_TIME=$(cat "$STATE_FILE" 2>/dev/null || echo "")

# Check if this is a new post
if [ "$LATEST_TIME" != "$LAST_TIME" ]; then
    log "🆕 NEW POST DETECTED!"
    
    # Extract full post data
    LIKES=$(jq -r '.[0].likes // "0"' "$TEMP_JSON")
    REPLIES=$(jq -r '.[0].replies // "0"' "$TEMP_JSON")
    REPOSTS=$(jq -r '.[0].reposts // "0"' "$TEMP_JSON")
    URL=$(jq -r '.[0].url // ""' "$TEMP_JSON")
    FULL_TEXT=$(jq -r '.[0].text // ""' "$TEMP_JSON")
    
    log "📊 Engagement - Likes: $LIKES | Replies: $REPLIES | Reposts: $REPOSTS"
    
    # Update state file
    echo "$LATEST_TIME" > "$STATE_FILE"
    log "✅ State updated: $LATEST_TIME"
    
    # Clean up
    rm -f "$TEMP_JSON"
    
    # Output alert for cron/notification
    echo ""
    echo "🐦 BLACKSHARK NEW POST ALERT!"
    echo "=============================="
    echo "📅 Time: $LATEST_TIME"
    echo "🔗 URL: $URL"
    echo ""
    echo "📝 Content:"
    echo "${FULL_TEXT:0:300}"
    [ ${#FULL_TEXT} -gt 300 ] && echo "..."
    echo ""
    echo "📊 Engagement: $LIKES likes | $REPLIES replies | $REPOSTS reposts"
    echo "=============================="
    
    exit 0
else
    log "✓ No new posts (last: $LAST_TIME)"
    log "=== Check completed ==="
    rm -f "$TEMP_JSON"
    exit 0
fi
