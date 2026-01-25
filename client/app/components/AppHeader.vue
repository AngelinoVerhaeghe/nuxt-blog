<script setup>
const route = useRoute()

const isOpen = ref(false)

watch(
  () => route.fullPath,
  () => {
    isOpen.value = false
  },
)
</script>

<template>
  <header class="sticky top-0 z-50 border-b border-zinc-800/70 bg-zinc-950/80 backdrop-blur">
    <div class="mx-auto flex max-w-5xl items-center justify-between gap-4 px-6 py-4">
      <NuxtLink to="/" class="flex items-center gap-2 font-semibold tracking-tight text-zinc-100">
        <span class="inline-block h-2.5 w-2.5 rounded-full bg-sky-400" />
        Nuxt Blog
      </NuxtLink>

      <nav class="hidden items-center gap-6 text-sm text-zinc-300 md:flex">
        <NuxtLink to="/" class="hover:text-zinc-100">Home</NuxtLink>
        <NuxtLink to="/blog" class="hover:text-zinc-100">Blog</NuxtLink>
        <a href="http://localhost:8000/admin" class="hover:text-zinc-100" target="_blank" rel="noreferrer">
          Admin
        </a>
      </nav>

      <button
        class="inline-flex h-10 w-10 items-center justify-center rounded-md border border-zinc-800 bg-zinc-900 text-zinc-200 hover:bg-zinc-800 md:hidden"
        type="button"
        :aria-expanded="isOpen ? 'true' : 'false'"
        :aria-label="isOpen ? 'Close menu' : 'Open menu'"
        @click="isOpen = !isOpen"
      >
        <Icon v-if="!isOpen" name="heroicons:bars-3" class="h-5 w-5" />
        <Icon v-else name="heroicons:x-mark" class="h-5 w-5" />
      </button>
    </div>

    <div v-if="isOpen" class="border-t border-zinc-800/70 bg-zinc-950 md:hidden">
      <div class="mx-auto max-w-5xl px-6 py-4">
        <div class="grid gap-3 text-sm text-zinc-300">
          <NuxtLink to="/" class="rounded-md px-2 py-2 hover:bg-zinc-900 hover:text-zinc-100">Home</NuxtLink>
          <NuxtLink to="/blog" class="rounded-md px-2 py-2 hover:bg-zinc-900 hover:text-zinc-100">Blog</NuxtLink>
          <a
            href="http://localhost:8000/admin"
            class="rounded-md px-2 py-2 hover:bg-zinc-900 hover:text-zinc-100"
            target="_blank"
            rel="noreferrer"
          >
            Admin
          </a>
        </div>
      </div>
    </div>
  </header>
</template>

