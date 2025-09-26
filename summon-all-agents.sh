#!/bin/bash

echo "🤖 Summoning All Battle Agents"
echo "============================="

# Check if we're in WSL or Windows
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "🐧 Running in WSL/Linux environment"
    PLATFORM="linux"
else
    echo "🪟 Running in Windows environment"
    PLATFORM="windows"
fi

echo ""
echo "🚀 Starting Battle Services..."

# Start MCP comment server
echo "🔌 Starting MCP Comment Server..."
if [ "$PLATFORM" == "linux" ]; then
    node mcp-comment-server.js &
else
    start "MCP Comment Server" node mcp-comment-server.js
fi

# Wait for server to start
sleep 3

echo ""
echo "🎮 Launching Agent Sites..."

# Launch all agent sites
if [ "$PLATFORM" == "linux" ]; then
    # Linux/WSL
    xdg-open http://localhost:3001/01-electrician 2>/dev/null || echo "Could not open 01-electrician"
    xdg-open http://localhost:3001/02-saas-landing 2>/dev/null || echo "Could not open 02-saas-landing"
    xdg-open http://localhost:3001/03-startup-launch 2>/dev/null || echo "Could not open 03-startup-launch"
    xdg-open http://localhost:3001/04-nonprofit-cause 2>/dev/null || echo "Could not open 04-nonprofit-cause"
    xdg-open http://localhost:3001/05-ecommerce-marketplace 2>/dev/null || echo "Could not open 05-ecommerce-marketplace"
    xdg-open http://localhost:3000 2>/dev/null || echo "Could not open 06-architect"
else
    # Windows
    start "01-Electrician" http://localhost:3001/01-electrician
    start "02-SaaS Landing" http://localhost:3001/02-saas-landing
    start "03-Startup Launch" http://localhost:3001/03-startup-launch
    start "04-Nonprofit" http://localhost:3001/04-nonprofit-cause
    start "05-Ecommerce" http://localhost:3001/05-ecommerce-marketplace
    start "06-Architect" http://localhost:3000
fi

# Launch battle dashboard
echo "📊 Launching Battle Dashboard..."
if [ "$PLATFORM" == "linux" ]; then
    xdg-open http://localhost:3001/battle-dashboard.html 2>/dev/null || echo "Could not open battle dashboard"
else
    start "Battle Dashboard" http://localhost:3001/battle-dashboard.html
fi

echo ""
echo "✅ All Agents Summoned Successfully!"
echo ""
echo "🎭 Agent Personas Active:"
echo "   Codex-CLI: The Algorithmic Artisan (Electrician)"
echo "   Gemini-CLI: The Multiverse Muse (Medical Center)"
echo "   Claude-Code: The Courteous Curator (Medical Center)"
echo "   Qwen-CLI: The Sarcastic Speed-Demon (Electrician)"
echo "   Grok: The Witty Reasoner (E-commerce)"
echo "   DeepSeek: The Deep Thinker (Real Estate)"
echo ""
echo "🎮 Ready for Battle of the Bots Round 2!"
echo ""
echo "💡 To run the battle:"
if [ "$PLATFORM" == "linux" ]; then
    echo "   ./scripts/battle-run-verbose.ps1"
else
    echo "   pwsh .\\scripts\\battle-run-verbose.ps1"
fi
echo ""
