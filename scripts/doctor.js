#!/usr/bin/env node
'use strict';
const fs = require('fs');
const path = require('path');
const root = path.resolve(__dirname, '..');
const required = ['server.js','package.json','member-app/index.html','admin-app/index.html','shared/big-server-client.js'];
let ok = true;
for (const rel of required) {
  const file = path.join(root, rel);
  if (!fs.existsSync(file)) { console.error(`ERRO: faltando ${rel}`); ok = false; }
  else console.log(`OK: ${rel}`);
}
const data = path.join(root, 'data');
try { fs.mkdirSync(data, {recursive:true}); fs.accessSync(data, fs.constants.W_OK); console.log(`OK: data gravável (${data})`); }
catch (err) { console.error(`ERRO: data sem escrita: ${err.message}`); ok = false; }
console.log(ok ? 'Big Doctor: aprovado.' : 'Big Doctor: falhou.');
process.exit(ok ? 0 : 1);
