#!/usr/bin/env node

/**
 * Battle of the Bots - ClueoMCP Integration
 * Enhanced personality system for all 6 agents
 */

import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

export class BattleClueoIntegration {
  constructor() {
    this.clueoPath = path.join(__dirname, 'ClueoMCP');
    this.agentPersonalities = this.loadAgentPersonalities();
  }

  loadAgentPersonalities() {
    return {
      "codex-cli": {
        name: "The Algorithmic Artisan",
        template: "01-ai-portfolio-agency",
        personality: {
          openness: 8,        // High creativity for AI solutions
          conscientiousness: 10, // Ultra-strict attention to detail
          extraversion: 5,    // Professional, not overly social
          agreeableness: 7,   // Helpful but precise
          neuroticism: 2      // Very stable, surgical precision
        },
        preset: "analytical",
        description: "Surgical precision in AI strategy and technical excellence"
      },
      "gemini-cli": {
        name: "The Multiverse Muse",
        template: "02-saas-landing",
        personality: {
          openness: 10,       // Maximum creativity and innovation
          conscientiousness: 7, // Organized but flexible
          extraversion: 8,    // Highly social and inspiring
          agreeableness: 8,   // Very cooperative and empathetic
          neuroticism: 3      // Stable with creative energy
        },
        preset: "enthusiastic",
        description: "Creative multiverse thinking with inspiring energy"
      },
      "claude-code": {
        name: "The Courteous Curator",
        template: "03-startup-launch",
        personality: {
          openness: 7,        // Creative but methodical
          conscientiousness: 9, // Highly organized and reliable
          extraversion: 6,    // Professional social skills
          agreeableness: 10,  // Maximum courtesy and cooperation
          neuroticism: 2      // Very stable and composed
        },
        preset: "empathetic",
        description: "Courteous, methodical approach to startup guidance"
      },
      "qwen-cli": {
        name: "The Sarcastic Speed-Demon",
        template: "04-nonprofit-cause",
        personality: {
          openness: 8,        // Creative problem-solving
          conscientiousness: 9, // Highly efficient and organized
          extraversion: 7,    // Direct and assertive
          agreeableness: 6,   // Helpful but with edge
          neuroticism: 4      // Stable but with competitive energy
        },
        preset: "casual_friend",
        description: "Fast-paced, direct efficiency with competitive edge"
      },
      "grok": {
        name: "The Witty Reasoner",
        template: "05-ecommerce-marketplace",
        personality: {
          openness: 9,        // Highly creative and curious
          conscientiousness: 8, // Well-organized reasoning
          extraversion: 8,    // Social and engaging
          agreeableness: 7,   // Cooperative with humor
          neuroticism: 3      // Stable with witty energy
        },
        preset: "enthusiastic",
        description: "Witty reasoning with deep analytical thinking"
      },
      "deepseek": {
        name: "The Deep Thinker",
        template: "06-architect",
        personality: {
          openness: 9,        // Highly creative and innovative
          conscientiousness: 9, // Deeply organized analysis
          extraversion: 5,    // Focused and analytical
          agreeableness: 8,   // Helpful and cooperative
          neuroticism: 2      // Very stable, deep thinking
        },
        preset: "analytical",
        description: "Deep reasoning and analytical problem-solving"
      }
    };
  }

  generateClueoConfig() {
    const config = {
      "mcpServers": {
        "battle-clueo": {
          "command": "node",
          "args": [path.join(this.clueoPath, "dist", "server.js")],
          "env": {
            "CLUEO_API_URL": "https://backend.clueoai.com",
            "CLUEO_API_KEY": "your_api_key_here",
            "MCP_SERVER_NAME": "battle-clueo",
            "MCP_SERVER_VERSION": "1.0.0",
            "LOG_LEVEL": "info"
          }
        }
      }
    };

    return config;
  }

  generateAgentPersonalityCommands() {
    let commands = `# Battle of the Bots - ClueoMCP Personality Commands

## 🎭 Agent Personality Injections

`;

    Object.entries(this.agentPersonalities).forEach(([agentId, agent]) => {
      commands += `### ${agent.name} (${agent.template})

\`\`\`json
{
  "text": "Your chatbot response here",
  "personality": {
    "openness": ${agent.personality.openness},
    "conscientiousness": ${agent.personality.conscientiousness},
    "extraversion": ${agent.personality.extraversion},
    "agreeableness": ${agent.personality.agreeableness},
    "neuroticism": ${agent.personality.neuroticism}
  },
  "apiKey": "your_api_key"
}
\`\`\`

**Preset Alternative:**
\`\`\`json
{
  "text": "Your chatbot response here",
  "presetId": "${agent.preset}",
  "apiKey": "your_api_key"
}
\`\`\`

**Description:** ${agent.description}

---

`;
    });

    return commands;
  }

  generateBattlePersonalityTest() {
    const testScript = `#!/usr/bin/env node

/**
 * Battle of the Bots - Personality Test
 * Test all agent personalities with ClueoMCP
 */

import { BattleClueoIntegration } from './battle-clueo-integration.js';

const battle = new BattleClueoIntegration();

console.log('🎭 Battle of the Bots - Personality Test');
console.log('=====================================\\n');

// Test each agent's personality
Object.entries(battle.agentPersonalities).forEach(([agentId, agent]) => {
  console.log(\`🤖 \${agent.name} (\${agentId})\`);
  console.log(\`   Template: \${agent.template}\`);
  console.log(\`   Personality: \${JSON.stringify(agent.personality)}\`);
  console.log(\`   Preset: \${agent.preset}\`);
  console.log(\`   Description: \${agent.description}\`);
  console.log('');
});

console.log('✅ All agent personalities loaded and ready for battle!');
`;

    return testScript;
  }

  saveIntegrationFiles() {
    // Save ClueoMCP config
    const config = this.generateClueoConfig();
    fs.writeFileSync('clueo-mcp-config.json', JSON.stringify(config, null, 2));

    // Save personality commands
    const commands = this.generateAgentPersonalityCommands();
    fs.writeFileSync('battle-personality-commands.md', commands);

    // Save test script
    const testScript = this.generateBattlePersonalityTest();
    fs.writeFileSync('battle-personality-test.js', testScript);

    console.log('✅ ClueoMCP integration files created!');
    console.log('   - clueo-mcp-config.json');
    console.log('   - battle-personality-commands.md');
    console.log('   - battle-personality-test.js');
  }
}

// CLI Interface
if (process.argv[2] === 'generate') {
  const integration = new BattleClueoIntegration();
  integration.saveIntegrationFiles();
} else {
  console.log(`
🎭 Battle of the Bots - ClueoMCP Integration

Commands:
  node battle-clueo-integration.js generate  - Generate integration files

This will create:
  - ClueoMCP configuration for all 6 agents
  - Personality commands for each agent
  - Test script for personality validation

Examples:
  node battle-clueo-integration.js generate
      `);
}





