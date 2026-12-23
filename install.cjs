#!/usr/bin/env node
const { spawnSync } = require('node:child_process');
const path = require('node:path');
const client = process.argv[2] || 'project';
if (!['project','setup','codex','claude','cursor','claude-desktop'].includes(client) || !['win32','darwin'].includes(process.platform)) {
  console.error('macOS or Windows required. Choose project, setup, codex, claude, cursor, or claude-desktop.');
  process.exit(2);
}
const extra = process.argv[3];
if (client !== 'project' && extra !== undefined && extra !== 'studio') {
  console.error('Optional profile: studio');
  process.exit(2);
}
const windows = process.platform === 'win32';
const shell = windows ? 'cmd.exe' : '/bin/bash';
const args = windows ? ['/d','/c','install.cmd'] : [path.join(__dirname,'install.sh')];
// The project folder goes through the environment: its name may hold any characters.
const env = client === 'project' ? { ...process.env, VM_PROJECT: path.resolve(extra || process.env.VM_PROJECT || process.cwd()) } : process.env;
const result = spawnSync(shell, [...args,client,...(client !== 'project' && extra ? [extra] : [])],{stdio:'inherit',cwd:__dirname,env});
if (result.error) console.error(result.error.message);
process.exitCode = result.status ?? 1;
