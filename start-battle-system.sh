#!/bin/bash

echo "🤖 Starting Battle of the Bots System"
echo "===================================="

# Kill any existing processes
echo "🧹 Cleaning up existing processes..."
pkill -f "node.*mcp-comment-server" 2>/dev/null || true
pkill -f "node.*battle-dashboard" 2>/dev/null || true

# Start MCP comment server
echo "🔌 Starting MCP Comment Server..."
node mcp-comment-server.js &
SERVER_PID=$!

# Wait for server to start
sleep 2

# Start battle dashboard
echo "📊 Starting Battle Dashboard..."
node battle-dashboard.js &
DASHBOARD_PID=$!

# Wait for dashboard to start
sleep 2

echo ""
echo "✅ Battle System Started Successfully!"
echo ""
echo "🌐 Services Running:"
echo "   MCP Comment Server: http://localhost:3001"
echo "   Battle Dashboard: http://localhost:3002"
echo ""
echo "🎮 Agent Sites:"
echo "   01-Electrician: http://localhost:3001/01-electrician"
echo "   02-SaaS Landing: http://localhost:3001/02-saas-landing"
echo "   03-Startup Launch: http://localhost:3001/03-startup-launch"
echo "   04-Nonprofit: http://localhost:3001/04-nonprofit-cause"
echo "   05-Ecommerce: http://localhost:3001/05-ecommerce-marketplace"
echo ""
echo "📋 To run the battle:"
echo "   ./scripts/battle-run-verbose.ps1"
echo ""
echo "🛑 To stop all services:"
echo "   pkill -f 'node.*mcp-comment-server'"
echo "   pkill -f 'node.*battle-dashboard'"
echo ""

# Keep script running
echo "Press Ctrl+C to stop all services..."
wait $SERVER_PID $DASHBOARD_PID
