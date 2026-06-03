import { defineCollection, z } from 'astro:content';

const posts = defineCollection({
  type: 'content',
  schema: z.object({
    title: z.string(),
    description: z.string(),
    pubDate: z.coerce.date(),
    updatedDate: z.coerce.date().optional(),
    category: z.enum(['Migration', 'Optimization', 'Security', 'Governance', 'Networking', 'Cost', 'DevOps']),
    tags: z.array(z.string()).optional(),
    author: z.string().default('Azure Migrate Team'),
    image: z.string().optional(),
    draft: z.boolean().default(false),
  }),
});

export const collections = { posts };
