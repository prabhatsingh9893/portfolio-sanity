import { readFile, readdir, writeFile } from 'node:fs/promises';

const output = new URL('../dist/', import.meta.url);
const contentApi = 'https://surabhimehrotra.vercel.app/api/content';
const pages = (await readdir(output)).filter(file => file.endsWith('.html'));

for (const file of pages) {
  const path = new URL(file, output);
  const html = await readFile(path, 'utf8');
  const standalone = html
    .replace(/(data-cms-page="[^"]+")/, '$1 data-cms-api="' + contentApi + '"')
    .replace(/\b(src|href)="\/assets\//g, '$1="assets/')
    .replaceAll('href="/#contact"', 'href="index.html#contact"');
  await writeFile(path, standalone);
}
await writeFile(new URL('.nojekyll', output), '');
