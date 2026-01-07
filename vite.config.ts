import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    host: true, // Ou '0.0.0.0'
    port: 5173,
    watch: {
      usePolling: true, // Garante que o Hot Reload funcione no Docker
    },
  },
})