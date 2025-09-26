@echo off
echo 🤖 SUMMONING WORKING AGENTS WITH MCP SERVERS...
echo.

echo 📦 Setting up MCP servers first...
call setup-mcp-servers.bat

echo.
echo 🎭 Setting up ClueoMCP personality layer...
call battle-clueo-integration.js generate

echo.
echo 🚀 Starting Grok (Ecommerce Marketplace) with MCP...
start "Grok - Ecommerce + MCP" cmd /k "cd 05-ecommerce-marketplace && echo Grok is ready for ecommerce battle! MCP server active!"

echo.
echo 💥 Starting Crush CLI (DeepSeek access) with MCP...
start "Crush CLI - DeepSeek + MCP" cmd /k "echo Crush CLI is ready for battle! Use 'deepseek' command to access DeepSeek for 06-Architect site! MCP server active!"

echo.
echo 🌐 Opening Battle Dashboard...
start "Battle Dashboard" battle-dashboard.html

echo.
echo 📊 Opening 06-Architect Site (DeepSeek's domain)...
start "06-Architect" http://localhost:3000

echo.
echo ✅ WORKING AGENTS SUMMONED WITH MCP SERVERS + CLUEO PERSONALITIES!
echo.
echo 🎯 Active Agents with MCP + ClueoMCP:
echo   - Grok (Ecommerce Marketplace) + MCP Server + Witty Reasoner Personality
echo   - Crush CLI + DeepSeek access + MCP Server + Deep Thinker Personality
echo   - DeepSeek (06-Architect) through Crush CLI + ClueoMCP Personality Layer
echo.
echo 🎭 ClueoMCP Personality Features:
echo   - Big Five personality engine for all agents
echo   - Real-time personality injection
echo   - Scientific personality modeling
echo   - Enterprise brand consistency
echo.
echo 🎪 Ready for ULTIMATE mini-battle with MCP + ClueoMCP power!
pause
