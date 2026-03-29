#!/bin/bash
# X-Research: Viral Post Scout - HEADED MODE VERSION
# Runs with virtual display (Xvfb) for organic behavior

set -e

# Configuration
DB_FILE="/root/.openclaw/workspace/x-affiliate/data/viral-posts.db"
LOG_FILE="/root/.openclaw/workspace/x-affiliate/logs/x-research.log"
VIRAL_THRESHOLD=800000
DISPLAY_NUM=99

# Ensure directories
mkdir -p "$(dirname "$DB_FILE")"
mkdir -p "$(dirname "$LOG_FILE")"

# Setup virtual display
setup_display() {
    # Check if Xvfb is installed
    if ! command -v Xvfb &> /dev/null; then
        log "Installing Xvfb..."
        apt-get update -qq && apt-get install -y -qq xvfb &> /dev/null || {
            log "WARNING: Could not install Xvfb, falling back to headless"
            return 1
        }
    fi
    
    # Kill existing Xvfb on display :99
    pkill -f "Xvfb :${DISPLAY_NUM}" 2>/dev/null || true
    
    # Start virtual display
    Xvfb :${DISPLAY_NUM} -screen 0 1920x1080x24 -ac &
    XVFB_PID=$!
    export DISPLAY=:${DISPLAY_NUM}
    
    log "Virtual display started on :${DISPLAY_NUM} (PID: $XVFB_PID)"
    sleep 2
    
    return 0
}

# Cleanup function
cleanup() {
    log "Cleaning up..."
    if [ -n "$XVFB_PID" ]; then
        kill $XVFB_PID 2>/dev/null || true
    fi
}
trap cleanup EXIT

# Logging
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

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

# Scout viral posts - HEADED MODE
scout_viral_headed() {
    log "=== X-Research Scout (HEADED MODE) Starting ==="
    
    # Setup virtual display
    if ! setup_display; then
        log "Falling back to headless mode..."
    fi
    
    cd /root/.openclaw/workspace/x-affiliate
    
    # Load auth with headed mode if display is available
    if [ -n "$DISPLAY" ]; then
        log "Using HEADED mode on display $DISPLAY"
        agent-browser --headed state load x-auth.json 2>/dev/null || true
        agent-browser --headed open "https://x.com/explore" 2>/dev/null
    else
        log "Using headless mode (no display)"
        agent-browser state load x-auth.json 2>/dev/null || true
        agent-browser open "https://x.com/explore" 2>/dev/null
    fi
    
    sleep 3
    
    # Organic scrolling (like human)
    log "Organic scrolling..."
    for i in 1 2 3; do
        if [ -n "$DISPLAY" ]; then
            agent-browser --headed scroll down 800 2>/dev/null || true
        else
            agent-browser scroll down 800 2>/dev/null || true
        fi
        sleep 2  # Human-like delay
    done
    
    # Extract posts
    log "Extracting posts..."
    
    if [ -n "$DISPLAY" ]; then
        POSTS_JSON=$(agent-browser --headed eval '
const posts = [];
document.querySelectorAll("article[data-testid=tweet]").forEach((article, idx) => {
    if (idx > 10) return;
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
    posts.push({author, text: text.slice(0,300), likes, views, url});
});
JSON.stringify(posts);
' 2>/dev/null | tail -1)
    else
        POSTS_JSON=$(agent-browser eval '
const posts = [];
document.querySelectorAll("article[data-testid=tweet]").forEach((article, idx) => {
    if (idx > 10) return;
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
    posts.push({author, text: text.slice(0,300), likes, views, url});
});
JSON.stringify(posts);
' 2>/dev/null | tail -1)
    fi

    # Process posts
    local found=0
    if echo "$POSTS_JSON" | jq -e '.[0]' > /dev/null 2>&1; then
        local count=$(echo "$POSTS_JSON" | jq 'length')
        log "Analyzing $count posts..."
        
        for i in $(seq 0 $((count - 1))); do
            local post=$(echo "$POSTS_JSON" | jq ".[$i]")
            local url=$(echo "$post" | jq -r '.url // empty')
            local author=$(echo "$post" | jq -r '.author // empty')
            local text=$(echo "$post" | jq -r '.text // empty')
            local views=$(echo "$post" | jq -r '.views // 0')
            local likes=$(echo "$post" | jq -r '.likes // 0')
            
            if [ "$views" -ge "$VIRAL_THRESHOLD" ] 2>/dev/null || [ "$likes" -ge 5000 ] 2>/dev/null; then
                if ! post_exists "$url"; then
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
                    log "VIRAL: @$author | Views: $views | Category: $category"
                fi
            fi
        done
    fi
    
    log "=== Found $found new viral posts ==="
}

# Main
main() {
    log "=== X-Research Viral Scout (HEADED MODE on VPS) ==="
    init_db
    scout_viral_headed
}

main "$@"
