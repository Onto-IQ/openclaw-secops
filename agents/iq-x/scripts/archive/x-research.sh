#!/bin/bash
# X-Research: Viral Post Scout - HEADED MODE (Production Ready)
# Uses Xvfb for virtual display on VPS

set -e

# Configuration
DB_FILE="/root/.openclaw/workspace/x-affiliate/data/viral-posts.db"
LOG_FILE="/root/.openclaw/workspace/x-affiliate/logs/x-research.log"
VIRAL_THRESHOLD=800000
DISPLAY_NUM=99

# Ensure directories
mkdir -p "$(dirname "$DB_FILE")"
mkdir -p "$(dirname "$LOG_FILE")"

# Logging
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Setup virtual display (Xvfb)
setup_display() {
    # Kill existing Xvfb
    pkill -f "Xvfb :${DISPLAY_NUM}" 2>/dev/null || true
    sleep 1
    
    # Start Xvfb
    Xvfb :${DISPLAY_NUM} -screen 0 1920x1080x24 -ac > /dev/null 2>&1 &
    export XVFB_PID=$!
    export DISPLAY=:${DISPLAY_NUM}
    
    log "Virtual display started on :${DISPLAY_NUM}"
    sleep 2
}

# Cleanup
cleanup() {
    if [ -n "$XVFB_PID" ]; then
        kill $XVFB_PID 2>/dev/null || true
        log "Virtual display stopped"
    fi
}
trap cleanup EXIT

# Init database
init_db() {
    if [ ! -f "$DB_FILE" ]; then
        sqlite3 "$DB_FILE" "CREATE TABLE IF NOT EXISTS viral_posts (id INTEGER PRIMARY KEY, post_url TEXT UNIQUE, author TEXT, content TEXT, views INTEGER, likes INTEGER, category TEXT, discovered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, status TEXT DEFAULT 'new');"
        log "Database initialized"
    fi
}

# Check if post exists
post_exists() {
    local url="$1"
    local count=$(sqlite3 "$DB_FILE" "SELECT COUNT(*) FROM viral_posts WHERE post_url = '$url';")
    [ "$count" -gt 0 ]
}

# Save post
save_post() {
    local url="$1"
    local author="$2"
    local content="$3"
    local views="$4"
    local likes="$5"
    local category="$6"
    
    content=$(echo "$content" | sed "s/'/''/g")
    
    sqlite3 "$DB_FILE" "INSERT OR IGNORE INTO viral_posts (post_url, author, content, views, likes, category) VALUES ('$url', '$author', '$content', $views, $likes, '$category');"
}

# Main scout function
scout_viral() {
    log "=== X-Research Scout (HEADED MODE) ==="
    
    # Setup display
    setup_display
    
    cd /root/.openclaw/workspace/x-affiliate
    
    # Load auth and open X
    log "Loading X with headed mode..."
    agent-browser --headed state load x-auth.json 2>/dev/null || true
    sleep 2
    
    agent-browser --headed open "https://x.com/explore" 2>/dev/null || {
        log "WARNING: Could not open X, may need to refresh auth"
        return 1
    }
    
    log "Waiting for page load..."
    sleep 5
    
    # Organic scrolling (human-like)
    log "Scrolling..."
    for i in 1 2 3; do
        agent-browser --headed scroll down 800 2>/dev/null || true
        sleep 2
    done
    
    # Extract posts
    log "Extracting posts..."
    POSTS_JSON=$(agent-browser --headed eval '
const posts = [];
document.querySelectorAll("article[data-testid=tweet]").forEach((article, idx) => {
    if (idx > 15) return;
    try {
        const textEl = article.querySelector("[data-testid=tweetText]");
        const text = textEl ? textEl.innerText : "";
        const authorEl = article.querySelector("a[href^=/]");
        const author = authorEl ? authorEl.getAttribute("href").split("/")[1] : "";
        const likesEl = article.querySelector("[data-testid=like]");
        const likes = likesEl ? parseInt(likesEl.innerText.replace(/[^0-9]/g, "")) || 0 : 0;
        const viewsEl = article.querySelector("[data-testid=analyticsButton]");
        let views = 0;
        if (viewsEl) {
            const vt = viewsEl.innerText.replace(/[^0-9KMB]/g, "");
            if (vt.includes("K")) views = parseFloat(vt) * 1000;
            else if (vt.includes("M")) views = parseFloat(vt) * 1000000;
            else views = parseInt(vt) || 0;
        }
        const timeEl = article.querySelector("time");
        const url = timeEl && author ? "https://x.com/" + author + "/status/" + timeEl.closest("a").href.split("/").pop() : "";
        if (url) posts.push({author, text: text.slice(0,300), likes, views, url});
    } catch(e) {}
});
JSON.stringify(posts);
' 2>/dev/null | tail -1)

    # Process found posts
    local found=0
    if echo "$POSTS_JSON" | jq -e '.[0]' > /dev/null 2>&1; then
        local count=$(echo "$POSTS_JSON" | jq 'length')
        log "Found $count posts to analyze"
        
        for i in $(seq 0 $((count - 1))); do
            local post=$(echo "$POSTS_JSON" | jq ".[$i]")
            local url=$(echo "$post" | jq -r '.url // empty')
            local author=$(echo "$post" | jq -r '.author // empty')
            local text=$(echo "$post" | jq -r '.text // empty')
            local views=$(echo "$post" | jq -r '.views // 0')
            local likes=$(echo "$post" | jq -r '.likes // 0')
            
            # Check viral threshold
            if [ "$views" -ge "$VIRAL_THRESHOLD" ] 2>/dev/null || [ "$likes" -ge 5000 ] 2>/dev/null; then
                if ! post_exists "$url"; then
                    # Determine category
                    local category="general"
                    local lt=$(echo "$text" | tr '[:upper:]' '[:lower:]')
                    case "$lt" in
                        *crypto*|*bitcoin*|*ethereum*|*web3*|*nft*) category="crypto" ;;
                        *health*|*fitness*|*gym*|*workout*|*สุขภาพ*) category="health" ;;
                        *beauty*|*skincare*|*makeup*|*ความงาม*) category="beauty" ;;
                        *food*|*restaurant*|*อาหาร*) category="food" ;;
                        *travel*|*hotel*|*เที่ยว*) category="travel" ;;
                        *tech*|*gadget*|*phone*|*มือถือ*|*กล้อง*) category="technology" ;;
                    esac
                    
                    save_post "$url" "$author" "$text" "$views" "$likes" "$category"
                    found=$((found + 1))
                    log "🎯 VIRAL: @$author | Views: $views | Likes: $likes | Category: $category"
                fi
            fi
        done
    else
        log "No posts extracted (may need auth refresh)"
    fi
    
    log "=== Scout complete: $found new viral posts ==="
}

# Main
main() {
    log ""
    log "╔════════════════════════════════════╗"
    log "║  X-Research Scout - HEADED MODE    ║"
    log "║  Xvfb + Organic Behavior           ║"
    log "╚════════════════════════════════════╝"
    
    init_db
    scout_viral
}

main "$@"
