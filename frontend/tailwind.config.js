/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      boxShadow: {
        'clay': '8px 8px 16px #d1d9e6, -8px -8px 16px #ffffff',
        'clay-inset': 'inset 4px 4px 8px #d1d9e6, inset -4px -4px 8px #ffffff',
        'clay-card': '10px 10px 20px #e0cfc5, -10px -10px 20px #fff4e9',
        'clay-btn': '5px 5px 10px #e0cfc5, -5px -5px 10px #fff4e9',
        'clay-btn-active': 'inset 5px 5px 10px #e0cfc5, inset -5px -5px 10px #fff4e9',
      },
      colors: {
        clay: {
          bg: '#f3e6de', // Soft peach/beige background
          card: '#fdf6ef',
          primary: '#e89c68', // Vibrant orange
          secondary: '#8dbbb1', // Soft green
          text: '#4a4a4a',
        }
      }
    },
  },
  plugins: [],
}
