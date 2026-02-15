#!/bin/bash
# Start Chrome with remote debugging enabled for MCP Puppeteer

echo "🚀 Starting Chrome with remote debugging..."
echo "   Port: 9222"
echo ""

# Kill existing Chrome instances (optional, comment out if you want to keep them)
# pkill -f "chrome.*remote-debugging" 2>/dev/null

# Start Chrome with remote debugging
/opt/google/chrome/chrome \
    --remote-debugging-port=9222 \
    --user-data-dir="$HOME/.chrome-debug-profile" \
    --no-first-run \
    --no-default-browser-check \
    > /dev/null 2>&1 &

CHROME_PID=$!
sleep 2

if ps -p $CHROME_PID > /dev/null; then
    echo "✅ Chrome started with PID: $CHROME_PID"
    echo "   Remote debugging: http://localhost:9222"
    echo ""
    echo "📝 Now you can:"
    echo "   - Ask Cursor agent to use Puppeteer MCP tools"
    echo "   - Navigate, click, fill forms automatically"
    echo "   - Take screenshots"
    echo ""
    echo "💡 Example: 'Use Puppeteer to navigate to http://127.0.0.1:18789 and take a screenshot'"
else
    echo "❌ Failed to start Chrome"
    exit 1
fi
