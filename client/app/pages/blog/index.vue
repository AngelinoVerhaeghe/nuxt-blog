<script setup>
const route = useRoute()
const router = useRouter()
const { list } = useBlogPosts()

const page = computed(() => {
  const p = Number(route.query.page ?? 1)
  return Number.isFinite(p) && p > 0 ? p : 1
})

const perPage = 10

const { data, pending, error, refresh } = await useAsyncData(
  () => `blog-index:${page.value}`,
  () => list({ page: page.value, per_page: perPage }),
  { watch: [page] },
)

const posts = computed(() => data.value?.data ?? [])
const meta = computed(() => data.value?.meta ?? {})
const errorMessage = computed(() => {
  const e = error.value
  if (!e) return ''
  return (e && typeof e === 'object' && 'message' in e) ? String(e.message) : String(e)
})

function goToPage(p) {
  router.push({ query: { ...route.query, page: String(p) } })
}
</script>

<template>
  <div>
    <div class="flex items-end justify-between gap-6">
      <div>
        <h1 class="text-3xl font-semibold tracking-tight">Blog</h1>
        <p class="mt-2 text-zinc-400">Latest posts from the API.</p>
      </div>
      <button
        class="rounded-md border border-zinc-800 bg-zinc-900 px-3 py-2 text-sm hover:bg-zinc-800"
        :disabled="pending"
        @click="refresh()"
      >
        Refresh
      </button>
    </div>

    <div v-if="error" class="mt-8 rounded-lg border border-red-900/40 bg-red-950/30 p-4">
      <div class="font-medium">Failed to load posts</div>
      <div class="mt-1 text-sm text-red-200/80">
        {{ errorMessage }}
      </div>
    </div>

    <div v-else class="mt-10">
      <div v-if="pending && posts.length === 0" class="text-zinc-400">Loading…</div>

      <div v-else class="grid gap-6 md:grid-cols-2 lg:grid-cols-1">
        <BlogCard v-for="post in posts" :key="post.id" :post="post" />
      </div>

      <div class="mt-10 flex items-center justify-between gap-4">
        <button
          class="rounded-md border border-zinc-800 bg-zinc-900 px-3 py-2 text-sm disabled:opacity-50"
          :disabled="(meta.current_page ?? 1) <= 1 || pending"
          @click="goToPage((meta.current_page ?? 1) - 1)"
        >
          Previous
        </button>

        <div class="text-sm text-zinc-400">
          Page {{ meta.current_page ?? page }}<span v-if="meta.last_page"> / {{ meta.last_page }}</span>
        </div>

        <button
          class="rounded-md border border-zinc-800 bg-zinc-900 px-3 py-2 text-sm disabled:opacity-50"
          :disabled="(!!meta.last_page && (meta.current_page ?? 1) >= meta.last_page) || pending"
          @click="goToPage((meta.current_page ?? 1) + 1)"
        >
          Next
        </button>
      </div>
    </div>
  </div>
</template>

