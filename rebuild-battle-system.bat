@echo off
echo 🤖 Rebuilding Battle of the Bots System from Scratch
echo =====================================================

echo.
echo Step 1: Setting up battle directories...
if not exist "battle-logs" mkdir battle-logs
if not exist ".agent-content" mkdir .agent-content

echo.
echo Step 2: Generating fresh content for all agents...
node agent-automation/generate-content.js --template=01-electrician
node agent-automation/generate-content.js --template=02-saas-landing  
node agent-automation/generate-content.js --template=03-startup-launch
node agent-automation/generate-content.js --template=04-nonprofit-cause
node agent-automation/generate-content.js --template=05-ecommerce-marketplace

echo.
echo Step 3: Setting up MCP servers...
if not exist "mcp-comment-server.js" (
    echo Creating MCP comment server...
    echo // MCP Comment Server > mcp-comment-server.js
    echo const express = require('express'); >> mcp-comment-server.js
    echo const app = express(); >> mcp-comment-server.js
    echo app.use(express.json()); >> mcp-comment-server.js
    echo // Add more server code here >> mcp-comment-server.js
)

echo.
echo Step 4: Starting battle services...
echo Starting comment server...
start "MCP Comment Server" node mcp-comment-server.js

echo.
echo Step 5: Launching battle dashboard...
start "Battle Dashboard" battle-dashboard.html

echo.
echo Step 6: Opening agent sites...
start "01-Electrician" http://localhost:3001/01-electrician
start "02-SaaS Landing" http://localhost:3002/02-saas-landing
start "03-Startup Launch" http://localhost:3003/03-startup-launch
start "04-Nonprofit" http://localhost:3004/04-nonprofit-cause
start "05-Ecommerce" http://localhost:3005/05-ecommerce-marketplace

echo.
echo ✅ Battle system rebuilt and launched!
echo.
echo 🎮 Ready for Battle of the Bots Round 2!
echo.
pause
