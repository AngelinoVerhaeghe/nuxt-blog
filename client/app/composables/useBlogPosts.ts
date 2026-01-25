export type BlogPostStatus = 'draft' | 'published'

export interface BlogPostAuthor {
  id: number
  name: string
}

export interface BlogPost {
  id: number
  title: string
  slug: string
  excerpt: string | null
  content: string
  featured_image: string | null
  featured_image_url: string | null
  status: BlogPostStatus
  published_at: string | null
  created_at: string | null
  updated_at: string | null
  author?: BlogPostAuthor
}

// Laravel pagination shape (BlogPostResource::collection($paginator))
export interface PaginatedResponse<T> {
  data: T[]
  links?: unknown
  meta?: {
    current_page?: number
    last_page?: number
    per_page?: number
    total?: number
  }
}

export function useBlogPosts() {
  const { public: publicConfig } = useRuntimeConfig()
  const baseURL = publicConfig.apiBase

  const list = (params?: { page?: number; per_page?: number }) => {
    return $fetch<PaginatedResponse<BlogPost>>('/v1/posts', {
      baseURL,
      params,
    })
  }

  const getBySlug = (slug: string) => {
    return $fetch<{ data: BlogPost }>('/v1/posts/' + encodeURIComponent(slug), {
      baseURL,
    })
  }

  return { list, getBySlug }
}

