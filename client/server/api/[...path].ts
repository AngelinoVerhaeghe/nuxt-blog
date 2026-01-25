export default defineEventHandler(async (event) => {
  // Proxy /api/* to the Laravel nginx service inside Docker.
  // This keeps the browser calling same-origin (/api/...) while SSR + CSR both work.
  const url = getRequestURL(event)
  return proxyRequest(event, `http://laravel_nginx${url.pathname}${url.search}`)
})

