import { defineConfig } from 'vite'
import RubyPlugin from 'vite-plugin-ruby'
import viteCompression from "vite-plugin-compression";
import FullReload from "vite-plugin-full-reload";
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  plugins: [
    FullReload(["app/routes/**/*", "app/views/**/*"], {delay: 200}),
    RubyPlugin(),
    viteCompression({algorithm: "brotliCompress", ext: ".br"}),
    tailwindcss()
  ],
})
