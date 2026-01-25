import tailwindcss from "@tailwindcss/vite";

// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  css: ['./app/assets/css/main.css'],
  modules: ['@nuxt/fonts', '@nuxt/icon', '@nuxt/image'],
  runtimeConfig: {
    public: {
      // Use same-origin proxy to avoid Docker hostnames in browser.
      apiBase: process.env.API_BASE || '/api'
    }
  },
  vite: {
    plugins: [tailwindcss()],
  },
  app: {
    head: {
      htmlAttrs: {
        lang: 'en',
      },
      title: 'My App',
      meta: [
        { name: 'description', content: 'My App description' },
      ],
      bodyAttrs: {
        class: 'smooth-scroll antialiased bg-zinc-950 text-zinc-100 overflow-x-hidden',
      },
    },
  },
  fonts: {
    families: [
      {
        name: "Tomorrow",
        provider: "google",
        weights: ["300", "400", "500", "600", "700"],
      },
      {
        name: "Inter",
        provider: "google",
        weights: ["300", "400", "500", "600", "700"],
      },
    ],
  }
})