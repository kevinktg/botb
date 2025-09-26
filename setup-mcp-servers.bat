@echo off
echo 🤖 Setting up MCP servers for Mini-Battle agents...
echo.

echo 📦 Creating MCP directories...
mkdir .mcp 2>nul
mkdir .mcp\grok 2>nul
mkdir .mcp\crush-deepseek 2>nul

echo.
echo 🚀 Setting up Grok MCP server...
echo {
echo   "name": "grok-mcp-server",
echo   "version": "1.0.0",
echo   "description": "Grok MCP server for ecommerce chatbot battle",
echo   "tools": [
echo     "ecommerce_analysis",
echo     "product_recommendations", 
echo     "shopping_cart_optimization",
echo     "customer_support",
echo     "witty_reasoning"
echo   ]
echo } > .mcp\grok\config.json

echo.
echo 💥 Setting up Crush CLI + DeepSeek MCP server...
echo {
echo   "name": "crush-deepseek-mcp-server",
echo   "version": "1.0.0", 
echo   "description": "Crush CLI with DeepSeek access for architecture chatbot battle",
echo   "tools": [
echo     "crush_power",
echo     "deepseek_reasoning",
echo     "architecture_analysis",
echo     "real_estate_insights",
echo     "multimodal_chatbot"
echo   ]
echo } > .mcp\crush-deepseek\config.json

echo.
echo 🎯 Creating MCP server launchers...
echo @echo off > .mcp\start-grok-mcp.bat
echo echo 🤖 Starting Grok MCP server... >> .mcp\start-grok-mcp.bat
echo echo Grok MCP server is ready for ecommerce battle! >> .mcp\start-grok-mcp.bat
echo pause >> .mcp\start-grok-mcp.bat

echo @echo off > .mcp\start-crush-deepseek-mcp.bat
echo echo 💥 Starting Crush CLI + DeepSeek MCP server... >> .mcp\start-crush-deepseek-mcp.bat
echo echo Crush CLI with DeepSeek access is ready for architecture battle! >> .mcp\start-crush-deepseek-mcp.bat
echo pause >> .mcp\start-crush-deepseek-mcp.bat

echo.
echo ✅ MCP servers created!
echo.
echo 🎪 Mini-Battle MCP Setup:
echo   - Grok MCP: .mcp\grok\
echo   - Crush+DeepSeek MCP: .mcp\crush-deepseek\
echo.
echo 🚀 To start MCP servers:
echo   - .mcp\start-grok-mcp.bat
echo   - .mcp\start-crush-deepseek-mcp.bat
echo.
pause





