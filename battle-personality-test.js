#!/usr/bin/env node

/**
 * Battle of the Bots - Personality Test
 * Test all agent personalities with ClueoMCP
 */

import { BattleClueoIntegration } from './battle-clueo-integration.js';

const battle = new BattleClueoIntegration();

console.log('🎭 Battle of the Bots - Personality Test');
console.log('=====================================\n');

// Test each agent's personality
Object.entries(battle.agentPersonalities).forEach(([agentId, agent]) => {
  console.log(`🤖 ${agent.name} (${agentId})`);
  console.log(`   Template: ${agent.template}`);
  console.log(`   Personality: ${JSON.stringify(agent.personality)}`);
  console.log(`   Preset: ${agent.preset}`);
  console.log(`   Description: ${agent.description}`);
  console.log('');
});

console.log('✅ All agent personalities loaded and ready for battle!');
