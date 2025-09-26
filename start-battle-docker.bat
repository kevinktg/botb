@echo off
echo 🤖 Starting Battle of the Bots Docker Services...

echo.
echo 📦 Building Docker containers...
docker-compose build

echo.
echo 🚀 Starting services...
docker-compose up -d

echo.
echo ✅ Battle of the Bots services are running!
echo.
echo 🌐 Access points:
echo   - Battle Dashboard: http://localhost:3002
echo   - Comment Server: http://localhost:3001
echo   - 06-Architect Site: http://localhost:3000
echo.
echo 📊 To view logs:
echo   docker-compose logs -f
echo.
echo 🛑 To stop services:
echo   docker-compose down
echo.
pause
