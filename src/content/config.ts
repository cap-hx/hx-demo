import { z, defineCollection } from 'astro:content'

const sectionsCollection = defineCollection({
  type: 'content',
  schema: z.object({
    title: z.string(),
    type: z.string(),
    order: z.number()
  })
})

export const collections = {
  'sections': sectionsCollection
}
