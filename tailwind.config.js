/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{ts,tsx}'],
  theme: {
    extend: {
      colors: {
        cream: '#fff8e7',
        wheat: '#f5deb3',
        cocoa: '#5b3a1d',
        leaf: '#7caa55',
        sky2: '#bfe5f3'
      },
      fontFamily: {
        round: ['"M PLUS Rounded 1c"', '"Hiragino Maru Gothic ProN"', 'system-ui', 'sans-serif']
      }
    }
  },
  plugins: []
};
