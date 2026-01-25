<template>
  <footer class="border-t border-zinc-800/70 bg-zinc-950">
    <div class="mx-auto max-w-5xl px-6 py-10">
      <div class="flex flex-col gap-6 md:flex-row md:items-center md:justify-between">
        <div>
          <div class="font-semibold text-zinc-100">Nuxt Blog</div>
          <div class="mt-1 text-sm text-zinc-400">Nuxt frontend · Laravel API · Filament admin</div>
        </div>

        <div class="flex flex-wrap gap-x-5 gap-y-2 text-sm text-zinc-400">
          <NuxtLink to="/" class="hover:text-zinc-200">Home</NuxtLink>
          <NuxtLink to="/blog" class="hover:text-zinc-200">Blog</NuxtLink>
          <a href="http://localhost:8000/admin" class="hover:text-zinc-200" target="_blank" rel="noreferrer">Admin</a>
        </div>
      </div>

      <div class="mt-8 text-xs text-zinc-500">
        © {{ new Date().getFullYear() }} · Built with Nuxt & Laravel
      </div>
    </div>
  </footer>
</template>

