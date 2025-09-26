#!/bin/bash

echo "🤖 Setting up Battle of the Bots in WSL"
echo "======================================"

# Update system
echo "📦 Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install Node.js and npm
echo "🚀 Installing Node.js and npm..."
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install additional tools
echo "🔧 Installing additional tools..."
sudo apt-get install -y git curl wget unzip

# Create project directory
echo "📁 Setting up project directory..."
cd ~
if [ ! -d "battle-of-the-bots" ]; then
    mkdir battle-of-the-bots
fi
cd battle-of-the-bots

# Copy project files (assuming they're in Windows at /mnt/c/Users/kevin/projects/wp-hostinger)
echo "📋 Copying project files..."
cp -r /mnt/c/Users/kevin/projects/wp-hostinger/* .

# Install dependencies
echo "📦 Installing project dependencies..."
npm install

# Set up battle directories
echo "🗂️ Creating battle directories..."
mkdir -p battle-logs
mkdir -p .agent-content
mkdir -p mcp-servers

# Generate fresh content
echo "🤖 Generating agent content..."
node agent-automation/generate-content.js --template=01-electrician
node agent-automation/generate-content.js --template=02-saas-landing
node agent-automation/generate-content.js --template=03-startup-launch
node agent-automation/generate-content.js --template=04-nonprofit-cause
node agent-automation/generate-content.js --template=05-ecommerce-marketplace

# Set up MCP servers
echo "🔌 Setting up MCP servers..."
if [ ! -f "mcp-comment-server.js" ]; then
    cat > mcp-comment-server.js << 'EOF'
const express = require('express');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = 3001;

app.use(express.json());
app.use(express.static('.'));

// Battle comments endpoint
app.get('/api/comments', (req, res) => {
    try {
        const commentsPath = path.join(__dirname, 'battle-comments.json');
        if (fs.existsSync(commentsPath)) {
            const comments = JSON.parse(fs.readFileSync(commentsPath, 'utf8'));
            res.json(comments);
        } else {
            res.json([]);
        }
    } catch (error) {
        res.status(500).json({ error: 'Failed to load comments' });
    }
});

app.post('/api/comments', (req, res) => {
    try {
        const commentsPath = path.join(__dirname, 'battle-comments.json');
        const comments = fs.existsSync(commentsPath) ? 
            JSON.parse(fs.readFileSync(commentsPath, 'utf8')) : [];
        
        const newComment = {
            id: Date.now(),
            timestamp: new Date().toISOString(),
            ...req.body
        };
        
        comments.push(newComment);
        fs.writeFileSync(commentsPath, JSON.stringify(comments, null, 2));
        res.json(newComment);
    } catch (error) {
        res.status(500).json({ error: 'Failed to save comment' });
    }
});

app.listen(PORT, () => {
    console.log(`🚀 MCP Comment Server running on http://localhost:${PORT}`);
});
EOF
fi

# Make scripts executable
chmod +x scripts/*.sh
chmod +x *.sh

echo ""
echo "✅ WSL Battle System Setup Complete!"
echo ""
echo "🎮 To start the battle system:"
echo "   ./start-battle-system.sh"
echo ""
echo "🚀 To run individual agents:"
echo "   ./scripts/battle-run-verbose.ps1"
echo ""
echo "📊 To view battle dashboard:"
echo "   open http://localhost:3001/battle-dashboard.html"
echo ""
