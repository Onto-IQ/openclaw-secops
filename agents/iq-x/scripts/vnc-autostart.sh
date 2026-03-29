#!/bin/bash
# Auto-start browser when VNC starts

export DISPLAY=:1
cd /root/.openclaw/workspace/x-affiliate

# Wait for X to be ready
sleep 3

# Load state
agent-browser state load x-auth.json 2>/dev/null

# Open browser
agent-browser --headed open https://x.com/login

# Keep running
wait
