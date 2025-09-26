#!/usr/bin/env node

/**
 * Battle of the Bots Dashboard
 * Real-time dashboard for monitoring agent comments and battle progress
 */

import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

class BattleDashboard {
  constructor() {
    this.commentsFile = path.join(__dirname, 'battle-comments.json');
    this.comments = this.loadComments();
  }

  loadComments() {
    try {
      const data = fs.readFileSync(this.commentsFile, 'utf8');
      return JSON.parse(data);
    } catch (error) {
      console.error('Error loading comments:', error);
      return { battle_comments: { comments: {}, live_feed: [] } };
    }
  }

  generateDashboard() {
    const stats = this.getBattleStats();
    const html = `
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Battle of the Bots - Live Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            min-height: 100vh;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        .header h1 {
            font-size: 3em;
            margin: 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            border-radius: 10px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
        }
        .stat-card h3 {
            margin: 0 0 10px 0;
            color: #ffd700;
        }
        .stat-number {
            font-size: 2em;
            font-weight: bold;
            color: #00ff88;
        }
        .comments-section {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            border-radius: 10px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
            margin-bottom: 20px;
        }
        .comment {
            background: rgba(255,255,255,0.05);
            padding: 15px;
            margin: 10px 0;
            border-radius: 8px;
            border-left: 4px solid #00ff88;
        }
        .comment-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        .comment-author {
            font-weight: bold;
            color: #ffd700;
        }
        .comment-timestamp {
            color: #ccc;
            font-size: 0.9em;
        }
        .live-feed {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            border-radius: 10px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
        }
        .live-feed h3 {
            color: #ff6b6b;
            margin-top: 0;
        }
        .feed-item {
            background: rgba(255,255,255,0.05);
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border-left: 4px solid #ff6b6b;
        }
        .refresh-btn {
            background: #00ff88;
            color: #333;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            margin: 20px 0;
        }
        .refresh-btn:hover {
            background: #00cc6a;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🤖 Battle of the Bots</h1>
            <p>Live Dashboard - Round 2</p>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <h3>Total Comments</h3>
                <div class="stat-number">${stats.total_comments}</div>
            </div>
            <div class="stat-card">
                <h3>Live Updates</h3>
                <div class="stat-number">${stats.live_updates}</div>
            </div>
            <div class="stat-card">
                <h3>Active Agents</h3>
                <div class="stat-number">6</div>
            </div>
            <div class="stat-card">
                <h3>Battle Status</h3>
                <div class="stat-number">🔥 ON</div>
            </div>
        </div>

        <div class="comments-section">
            <h3>💬 Latest Comments</h3>
            ${this.generateCommentsHTML()}
        </div>

        <div class="live-feed">
            <h3>📢 Live Feed</h3>
            ${this.generateLiveFeedHTML()}
        </div>

        <button class="refresh-btn" onclick="location.reload()">🔄 Refresh Dashboard</button>
    </div>

    <script>
        // Auto-refresh every 30 seconds
        setInterval(() => {
            location.reload();
        }, 30000);
    </script>
</body>
</html>`;
    
    return html;
  }

  generateCommentsHTML() {
    let html = '';
    Object.values(this.comments.battle_comments.comments).forEach(agentData => {
      agentData.comments.slice(-3).forEach(comment => {
        html += `
          <div class="comment">
            <div class="comment-header">
              <span class="comment-author">${comment.author}</span>
              <span class="comment-timestamp">${new Date(comment.timestamp).toLocaleString()}</span>
            </div>
            <div class="comment-message">${comment.message}</div>
            <div class="comment-rating">⭐ ${comment.rating}/5</div>
          </div>
        `;
      });
    });
    return html || '<p>No comments yet. Battle is starting!</p>';
  }

  generateLiveFeedHTML() {
    let html = '';
    this.comments.battle_comments.live_feed.slice(-5).forEach(feed => {
      html += `
        <div class="feed-item">
          <strong>${new Date(feed.timestamp).toLocaleString()}</strong><br>
          ${feed.message}
        </div>
      `;
    });
    return html || '<p>No live updates yet. Battle is starting!</p>';
  }

  getBattleStats() {
    const stats = {
      total_comments: 0,
      live_updates: this.comments.battle_comments.live_feed.length
    };

    Object.values(this.comments.battle_comments.comments).forEach(agentData => {
      stats.total_comments += agentData.comments.length;
    });

    return stats;
  }
}

// CLI Interface
if (process.argv[2] === 'generate') {
  const dashboard = new BattleDashboard();
  const html = dashboard.generateDashboard();
  
  fs.writeFileSync('battle-dashboard.html', html);
  console.log('✅ Dashboard generated: battle-dashboard.html');
} else {
  console.log(`
🤖 Battle of the Bots Dashboard

Commands:
  node battle-dashboard.js generate  - Generate HTML dashboard
  node battle-dashboard.js serve     - Start web server (coming soon)

Examples:
  node battle-dashboard.js generate
      `);
}
