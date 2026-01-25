<template>
  <div class="py-4">
    <div class="grid gap-10 lg:grid-cols-2 lg:items-center">
      <div>
        <div class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-900/40 px-3 py-1 text-xs text-zinc-300">
          <span class="h-2 w-2 rounded-full bg-emerald-400" />
          Nuxt + Laravel + Filament
        </div>

        <h1 class="mt-6 text-4xl font-semibold tracking-tight md:text-5xl">
          Blog platform with an admin panel.
        </h1>
        <p class="mt-4 text-zinc-300/90">
          Create posts in Filament (Laravel) and display them in Nuxt via your API.
        </p>

        <div class="mt-8 flex flex-wrap gap-3">
          <NuxtLink
            to="/blog"
            class="rounded-md bg-sky-500 px-4 py-2 text-sm font-medium text-zinc-950 hover:bg-sky-400"
          >
            View blog
          </NuxtLink>
          <a
            href="http://localhost:8000/admin"
            target="_blank"
            rel="noreferrer"
            class="rounded-md border border-zinc-800 bg-zinc-900 px-4 py-2 text-sm font-medium text-zinc-100 hover:bg-zinc-800"
          >
            Open admin
          </a>
        </div>
      </div>

      <div class="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-6">
        <div class="text-sm font-medium text-zinc-200">What’s included?</div>
        <ul class="mt-4 space-y-3 text-sm text-zinc-300">
          <li class="flex gap-3">
            <span class="mt-1 h-2 w-2 shrink-0 rounded-full bg-sky-400" />
            Public API endpoints (`/api/v1/posts`)
          </li>
          <li class="flex gap-3">
            <span class="mt-1 h-2 w-2 shrink-0 rounded-full bg-sky-400" />
            Filament admin to manage posts
          </li>
          <li class="flex gap-3">
            <span class="mt-1 h-2 w-2 shrink-0 rounded-full bg-sky-400" />
            Nuxt blog pages (listing + detail)
          </li>
        </ul>
      </div>
    </div>
  </div>
</template>