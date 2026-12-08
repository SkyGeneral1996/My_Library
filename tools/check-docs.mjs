// Dependency-free local documentation checks. Run from any directory with Node.js.
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const files = [];
function walk(directory) {
  for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
    if (['.git', 'node_modules'].includes(entry.name)) continue;
    const full = path.join(directory, entry.name);
    if (entry.isDirectory()) walk(full);
    else files.push(full);
  }
}
walk(root);
const errors = [];
let linkCount = 0;
const markdown = files.filter(file => file.endsWith('.md'));
for (const file of markdown) {
  const body = fs.readFileSync(file, 'utf8');
  const relative = path.relative(root, file);
  if (!/^# /m.test(body)) errors.push(`${relative}: missing title`);
  const fenceCount = (body.match(/^```/gm) || []).length;
  if (fenceCount % 2) errors.push(`${relative}: unclosed fenced code block`);
  // Inline relative file links only; headings and external URLs are excluded.
  const prose = body.replace(/^```[^\n]*\n[\s\S]*?^```\s*$/gm, '');
  for (const match of prose.matchAll(/\[[^\]\n]+\]\(([^\s)]+)\)/g)) {
    const href = match[1];
    if (/^(?:[a-z][a-z0-9+.-]*:|#|\/\/)/i.test(href)) continue;
    let target;
    try { target = decodeURIComponent(href.split(/[?#]/)[0]); }
    catch { errors.push(`${relative}: invalid URI ${href}`); continue; }
    if (!target) continue;
    linkCount++;
    const resolved = path.resolve(path.dirname(file), target);
    const boundary = path.relative(root, resolved);
    if (boundary.startsWith('..') || path.isAbsolute(boundary)) {
      errors.push(`${relative}: link escapes repository: ${href}`);
    } else if (!fs.existsSync(resolved)) {
      errors.push(`${relative}: missing link target: ${href}`);
    } else {
      // Check exact case, including on case-insensitive Windows volumes.
      let directory = root;
      for (const component of boundary.split(path.sep).filter(Boolean)) {
        if (!fs.readdirSync(directory).includes(component)) {
          errors.push(`${relative}: link case mismatch: ${href}`);
          break;
        }
        directory = path.join(directory, component);
      }
    }
  }
}
if (errors.length) {
  console.error(errors.join('\n'));
  process.exitCode = 1;
} else {
  console.log(`OK: ${markdown.length} Markdown files, ${linkCount} local links, balanced fences.`);
  console.log('External URLs, heading anchors and technical correctness are not checked.');
}
