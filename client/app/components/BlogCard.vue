<script setup>
defineProps({
  post: {
    type: Object,
    required: true,
  },
})
</script>

<template>
  <NuxtLink
    :to="`/blog/${encodeURIComponent(post.slug)}`"
    class="group flex h-full w-full min-w-0 flex-col rounded-xl border border-zinc-800 bg-zinc-900/40 p-4 transition hover:bg-zinc-900 sm:p-6"
  >
    <div class="flex h-full flex-col gap-4 sm:flex-row sm:gap-6">
      <div
        v-if="post.featured_image_url"
        class="shrink-0 overflow-hidden rounded-lg border border-zinc-800 bg-zinc-950/40 sm:w-28"
      >
        <img
          :src="post.featured_image_url"
          :alt="post.title"
          class="h-40 w-full object-cover transition group-hover:scale-[1.02] sm:h-20 sm:w-28"
          loading="lazy"
        />
      </div>

      <div class="min-w-0 flex-1">
        <div class="flex items-center gap-3">
          <h2 class="truncate text-lg font-semibold">{{ post.title }}</h2>
          <span
            v-if="post.published_at"
            class="shrink-0 rounded-full border border-zinc-800 bg-zinc-950 px-2 py-0.5 text-xs text-zinc-400"
          >
            {{ new Date(post.published_at).toLocaleDateString() }}
          </span>
        </div>

        <p v-if="post.excerpt" class="mt-2 line-clamp-3 text-sm text-zinc-300/90">
          {{ post.excerpt }}
        </p>
        <p v-else class="mt-2 text-sm text-zinc-500">No excerpt.</p>

        <div class="mt-4 text-xs text-zinc-500">
          <span v-if="post.author?.name">By {{ post.author.name }}</span>
        </div>
      </div>
    </div>
  </NuxtLink>
</template>

