import { readFile } from 'node:fs/promises';
import { resolve } from 'node:path';

export function readRecipeSource(id: string) {
  return readFile(resolve('public', 'recipes', `${id}.csd`), 'utf8');
}
