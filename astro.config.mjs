import { defineConfig } from "astro/config";

export default defineConfig({
  site: "https://robocanes.github.io",
  base: "/athome-quali",
  output: "static",
  build: { format: "file" },
  devToolbar: { enabled: false },
});
