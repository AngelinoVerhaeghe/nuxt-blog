<script setup>
const route = useRoute()
const slug = computed(() => String(route.params.slug))

const { getBySlug } = useBlogPosts()

const postRequest = useAsyncData(
  () => `blog-post:${slug.value}`,
  () => getBySlug(slug.value),
  { watch: [slug] },
)

const post = computed(() => postRequest.data.value?.data)
const isPending = computed(() => postRequest.pending.value)
const loadError = computed(() => postRequest.error.value)
const errorMessage = computed(() => {
  const e = loadError.value
  if (!e) return ''
  return (e && typeof e === 'object' && 'message' in e) ? String(e.message) : String(e)
})

useHead(() => ({
  title: post.value?.title ? `${post.value.title} · Blog` : 'Blog post',
  meta: post.value?.excerpt ? [{ name: 'description', content: post.value.excerpt }] : [],
}))
</script>

<template>
  <div>
    <NuxtLink to="/blog" class="text-sm text-zinc-400 hover:text-zinc-200">
      ← Back to blog
    </NuxtLink>

    <div v-if="loadError" class="mt-6 rounded-lg border border-red-900/40 bg-red-950/30 p-4">
      <div class="font-medium">Failed to load post</div>
      <div class="mt-1 text-sm text-red-200/80">
        {{ errorMessage }}
      </div>
    </div>

    <div v-else-if="isPending && !post" class="mt-6 text-zinc-400">Loading…</div>

    <article v-else-if="post" class="mt-6">
      <h1 class="text-3xl font-semibold tracking-tight">{{ post.title }}</h1>

      <div class="mt-3 flex flex-wrap items-center gap-x-3 gap-y-1 text-sm text-zinc-400">
        <span v-if="post.author?.name">By {{ post.author.name }}</span>
        <span v-if="post.published_at">• {{ new Date(post.published_at).toLocaleDateString() }}</span>
      </div>

      <div
        v-if="post.featured_image_url"
        class="mt-8 overflow-hidden rounded-xl border border-zinc-800 bg-zinc-900/40"
      >
        <img :src="post.featured_image_url" :alt="post.title" class="w-full object-cover" />
      </div>

      <p v-if="post.excerpt" class="mt-8 text-zinc-200/90">
        {{ post.excerpt }}
      </p>

      <div
        class="rich-content mt-8"
        v-html="post.content"
      />
    </article>
  </div>
</template>

