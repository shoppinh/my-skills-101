#!/usr/bin/env node
/**
 * Read skill categories from skills.sh.json (single source of truth).
 * Usage:
 *   node bundles.mjs list
 *   node bundles.mjs skills <id> [id...]
 *   node bundles.mjs ids
 */
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const manifestPath = join(__dirname, '..', '..', 'skills.sh.json');

const ALIASES = {
  engineering: 'engineering-flow',
  azure: 'azure-microsoft',
};

function slugify(title) {
  return title
    .toLowerCase()
    .replace(/&/g, 'and')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
}

function loadManifest() {
  const raw = readFileSync(manifestPath, 'utf8');
  const manifest = JSON.parse(raw);
  const bundles = (manifest.groupings ?? []).map((group) => {
    const id = group.id ?? slugify(group.title);
    return {
      id,
      title: group.title,
      description: group.description ?? '',
      skills: group.skills ?? [],
    };
  });
  return bundles;
}

function resolveId(input) {
  const normalized = input.trim().toLowerCase();
  return ALIASES[normalized] ?? normalized;
}

function main() {
  const [command, ...args] = process.argv.slice(2);
  const bundles = loadManifest();
  const byId = new Map(bundles.map((b) => [b.id, b]));

  if (command === 'list') {
    for (const bundle of bundles) {
      console.log(`${bundle.id}\t${bundle.title}\t${bundle.skills.length} skills`);
      if (bundle.description) {
        console.log(`  ${bundle.description}`);
      }
    }
    return;
  }

  if (command === 'ids') {
    console.log(bundles.map((b) => b.id).join('\n'));
    return;
  }

  if (command === 'skills') {
    if (args.length === 0) {
      console.error('Usage: node bundles.mjs skills <id> [id...]');
      process.exit(2);
    }
    const seen = new Set();
    const skills = [];
    for (const arg of args) {
      const id = resolveId(arg);
      const bundle = byId.get(id);
      if (!bundle) {
        console.error(`Unknown category: ${arg} (resolved: ${id})`);
        console.error(`Available: ${[...byId.keys()].join(', ')}`);
        process.exit(1);
      }
      for (const skill of bundle.skills) {
        if (!seen.has(skill)) {
          seen.add(skill);
          skills.push(skill);
        }
      }
    }
    console.log(skills.join('\n'));
    return;
  }

  console.error('Usage: node bundles.mjs <list|ids|skills> [args...]');
  process.exit(2);
}

main();
