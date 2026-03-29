#!/bin/bash
# X-Monitor: BlackShark Profile Tracker (Authenticated)
# Runs via cron every 2-4 hours

AGENT_DIR="/root/.openclaw/workspace/x-affiliate"
OBSIDIAN_VAULT="/root/.openclaw/obsidian/Onto-IQ"
ARCHIVE_FILE="$OBSIDIAN_VAULT/02 Cards/Ideas/BlackShark - Post Archive.md"
LOG_FILE="$AGENT_DIR/logs/x-monitor.log"
AUTH_STATE="$AGENT_DIR/x-auth.json"

mkdir -p "$(dirname "$LOG_FILE")"
mkdir -p "$(dirname "$ARCHIVE_FILE")"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "=== Starting BlackShark monitor ==="

# Close any existing browser
agent-browser close 2>/dev/null || true

# Load auth state
if [ -f "$AUTH_STATE" ]; then
    log "Loading auth state..."
    agent-browser state load "$AUTH_STATE"
else
    log "ERROR: Auth state not found at $AUTH_STATE"
    exit 1
fi

# Open BlackShark profile
log "Opening BlackShark profile..."
agent-browser open "https://x.com/blackshark0x" 2>&1 | tee -a "$LOG_FILE"

# Wait for page load
sleep 5

# Click retry if needed
agent-browser click "ลองอีกครั้ง" 2>/dev/null || true
sleep 3

# Take snapshot
log "Taking snapshot..."
SNAPSHOT=$(agent-browser snapshot -i 2>&1)
echo "$SNAPSHOT" >> "$LOG_FILE"

# Extract profile stats
FOLLOWERS=$(echo "$SNAPSHOT" | grep -oP '\d[,\d]* ผู้ติดตาม' | grep -oP '[\d,]+' | head -1 | tr -d ',')
FOLLOWING=$(echo "$SNAPSHOT" | grep -oP '\d[,\d]* กําลังติดตาม' | grep -oP '[\d,]+' | head -1 | tr -d ',')
log "Followers: ${FOLLOWERS:-N/A}, Following: ${FOLLOWING:-N/A}"

# Take screenshot
SCREENSHOT_DIR="$AGENT_DIR/screenshots"
mkdir -p "$SCREENSHOT_DIR"
SCREENSHOT_FILE="$SCREENSHOT_DIR/blackshark-$(date '+%Y%m%d-%H%M%S').png"
agent-browser screenshot "$SCREENSHOT_FILE" 2>/dev/null && log "Screenshot: $SCREENSHOT_FILE"

# Get latest post text
log "Extracting latest posts..."
POSTS_TEXT=$(agent-browser get text body 2>/dev/null | head -200)

# Close browser
agent-browser close 2>/dev/null || true

# Update archive
log "Updating Obsidian archive..."
CURRENT_DATE=$(date '+%Y-%m-%d')
CURRENT_TIME=$(date '+%H:%M:%S UTC')

# Append to archive
cat >> "$ARCHIVE_FILE" << EOF

---

## Monitor Check: $CURRENT_DATE $CURRENT_TIME

**Profile Stats:**
- Followers: ${FOLLOWERS:-N/A}
- Following: ${FOLLOWING:-N/A}
- Screenshot: \`$(basename "$SCREENSHOT_FILE" 2>/dev/null || echo "N/A")\`

**Latest Posts Preview:**
\`\`\`
${POSTS_TEXT:0:500}
\`\`\`

EOF

log "Archive updated"

# Git commit
cd "$OBSIDIAN_VAULT" && git add . && git commit -m "X-Monitor: BlackShark check $CURRENT_DATE" 2>/dev/null || true

# Push
git push 2>/dev/null || true

log "=== Monitor complete ==="
