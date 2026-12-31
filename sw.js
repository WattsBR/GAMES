// Busca sempre a versão nova na rede; sem internet, usa a última cópia guardada.
const CACHE = 'games-v3';
const ARQUIVOS = ['./', 'index.html', 'termos.html', 'privacidade.html', 'manifest.webmanifest', 'assets/logo.svg', 'assets/logo.ico', 'assets/logo.png', 'assets/icone-192.png', 'assets/fontes/jost.woff2'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(ARQUIVOS)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(ks => Promise.all(ks.filter(k => k.startsWith('games-') && k !== CACHE).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET' || new URL(e.request.url).origin !== location.origin) return;
  e.respondWith((async () => {
    const cache = await caches.open(CACHE);
    try {
      const r = await fetch(e.request, { cache: 'no-cache' }); // confere com o servidor, sem esperar o cache expirar
      if (r.ok) e.waitUntil(cache.put(e.request, r.clone()));
      return r;
    } catch (erro) {
      const guardado = await cache.match(e.request, { ignoreSearch: true }) ||
        (e.request.mode === 'navigate' && await cache.match('./'));
      if (guardado) return guardado;
      throw erro;
    }
  })());
});
