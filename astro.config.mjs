import { defineConfig } from 'astro/config';

// Статика: каждая страница — отдельный .html в dist/ (как у остальных микросайтов:
// nginx на sites-legacy отдаёт файлы, ссылки вида /legkie-vibroplity.html).
export default defineConfig({
  site: 'https://vibroplity.by',
  // Astro собирает с target "esnext", и Vite берёт его же для стилей: Lightning CSS переписывает
  // @media (max-width: 768px) в (width<=768px) и убирает -webkit-префиксы. iOS до 16.4 и старые Android
  // такие условия пропускают — телефон получает настольную вёрстку. Не убирать (09.12.2026).
  vite: { build: { cssTarget: ['chrome87', 'edge88', 'firefox78', 'safari14', 'ios14'] } },
  output: 'static',
  trailingSlash: 'never',
  build: { format: 'file', assets: 'assets' },
  compressHTML: true,
});
