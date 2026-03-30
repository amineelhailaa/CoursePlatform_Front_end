/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{vue,js,ts,jsx,tsx}"
  ],
  theme: {
    extend: {
      colors: {
        primary: "#5B95A8",
        brand: {
          dark: "#1a202c",
          gray: "#718096",
          light: "#f4f6F8",
        }
      }
    },
  },
  plugins: [],
}
