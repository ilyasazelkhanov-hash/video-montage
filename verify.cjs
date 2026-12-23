// Checks an installed video project: node verify.cjs "<project folder>"
const path = require('node:path');
const fs = require('node:fs');
const assert = require('node:assert/strict');
const { execFileSync, spawn } = require('node:child_process');
const dir = path.resolve(process.argv[2] || '.');
const { command, args, env } = JSON.parse(fs.readFileSync(path.join(dir, '.mcp.json'), 'utf8')).mcpServers['video-montage'];
assert.equal(env.VIDEO_MCP_WORKSPACE, dir);
assert(fs.readFileSync(path.join(dir, '.codex', 'config.toml'), 'utf8').includes('[mcp_servers.video-montage]'));
assert.equal(JSON.parse(fs.readFileSync(path.join(dir, '.agents', 'mcp_config.json'), 'utf8')).mcpServers['video-montage'].command, command);
assert(fs.readFileSync(path.join(dir, 'AGENTS.md'), 'utf8').includes('studio_settings'));
const all = { ...process.env, ...env };
const doctor = JSON.parse(execFileSync(command, [...args, 'doctor'], { encoding: 'utf8', env: all }));
assert(doctor.ready, JSON.stringify(doctor));
const info = JSON.parse(fs.readFileSync(path.join(path.dirname(command), 'runtime.json'), 'utf8'));
assert.deepEqual([info.platform, info.arch], [process.platform, process.arch]);
const server = spawn(command, args, { stdio: ['pipe', 'pipe', 'inherit'], env: all, cwd: dir });
const timeout = setTimeout(() => { server.kill(); throw Error('MCP timed out'); }, 60000);
const send = (id, method, params) => server.stdin.write(JSON.stringify({ jsonrpc: '2.0', id, method, params }) + '\n');
require('node:readline').createInterface({ input: server.stdout }).on('line', line => {
  const msg = JSON.parse(line);
  assert(!msg.error, JSON.stringify(msg.error));
  if (msg.id === 1) { send(undefined, 'notifications/initialized', {}); send(2, 'tools/list', {}); }
  if (msg.id === 2) {
    const names = msg.result.tools.map(t => t.name);
    for (const n of ['start', 'studio_panel', 'studio_settings', 'studio_social', 'studio_plan', 'film_plan', 'film_render', 'compose']) assert(names.includes(n), n);
    send(3, 'tools/call', { name: 'studio_settings', arguments: {} });
  }
  if (msg.id === 3) {
    // Nobody has typed a code on this computer: the door is closed and names the page where the code goes.
    assert(msg.result.isError && /studio_panel/.test(msg.result.content[0].text), msg.result.content[0].text);
    clearTimeout(timeout); server.stdin.end();
    console.log('Verified video project', info.platform, info.arch);
  }
});
send(1, 'initialize', { protocolVersion: '2025-06-18', capabilities: {}, clientInfo: { name: 'release-check', version: '1' } });
