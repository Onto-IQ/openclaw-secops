#!/bin/bash
# Start browser in VNC session for X login

export DISPLAY=:1

echo "Starting browser for X login..."
cd /root/.openclaw/workspace/x-affiliate

# Start browser
agent-browser --headed open https://x.com/login &

echo "Browser started!"
echo ""
echo "Instructions:"
echo "1. Login to X with your credentials"
echo "2. Complete 2FA if required"
echo "3. Then run: agent-browser --headed state save x-auth.json"
echo ""
echo "Current URL:"
sleep 3
agent-browser --headed get url