import tailwindcss from "@tailwindcss/vite";

// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  css: ['./app/assets/css/main.css'],
  modules: ['@nuxt/fonts', '@nuxt/icon', '@nuxt/image'],
  runtimeConfig: {
    public: {
      apiBase: process.env.API_BASE || 'http://localhost:8000/api'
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
        class: 'smooth-scroll antialiased',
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