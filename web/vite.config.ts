import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

const base = process.env.VITE_BASE || "/";

export default defineConfig({
  base,
  plugins: [react()],
  define: {
    __LF_VERSION__: JSON.stringify(process.env.LF_VERSION || "0.8.0"),
    __LF_COMMIT__: JSON.stringify(process.env.LF_COMMIT || "dev"),
  },
  build: {
    rollupOptions: {
      output: {
        manualChunks: {
          xterm: ["@xterm/xterm", "@xterm/addon-fit"],
          markdown: ["react-markdown", "remark-gfm"],
          react: ["react", "react-dom"],
        },
      },
    },
  },
  server: {
    port: 5174,
    proxy: {
      "/api": {
        target: "http://127.0.0.1:8091",
        ws: true,
        changeOrigin: true,
      },
    },
  },
});
