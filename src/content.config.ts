import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const recipes = defineCollection({
  loader: glob({ pattern: '*.md', base: './src/content/recipes' }),
  schema: z.object({
    title: z.string(),
    description: z.string(),
    category: z.string(),
    order: z.number().int().positive(),
    duration: z.number().positive(),
    concepts: z.array(z.string()).nonempty(),
  }),
});

export const collections = { recipes };
