<script setup>
import AppHeader from '~/components/AppHeader.vue'
import AppFooter from '~/components/AppFooter.vue'
</script>

<template>
  <div class="min-h-screen overflow-x-hidden bg-zinc-950 text-zinc-100">
    <AppHeader />
    <main class="mx-auto max-w-5xl px-6 py-12">
      <slot />
    </main>
    <AppFooter />
  </div>
</template>

