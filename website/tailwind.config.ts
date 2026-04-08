import type { Config } from 'tailwindcss';

const config: Config = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        background: '#0A0E17',
        surface: '#141A26',
        'surface-variant': '#1C2436',
        card: '#1A2133',
        primary: '#00D4FF',
        'primary-dark': '#0099BB',
        'primary-glow': 'rgba(0, 212, 255, 0.2)',
        warning: '#FF6B35',
        accent: '#7B2FFF',
        success: '#00E676',
        danger: '#FF3D71',
        'text-primary': '#E8F4FD',
        'text-secondary': '#6B8CAE',
        'text-hint': '#3D5166',
        border: '#243147',
        divider: '#1E2D42',
      },
      fontFamily: {
        rajdhani: ['Rajdhani', 'sans-serif'],
        sans: ['Inter', 'system-ui', 'sans-serif'],
      },
      boxShadow: {
        'glow-primary': '0 0 40px rgba(0, 212, 255, 0.25)',
        'glow-warning': '0 0 40px rgba(255, 107, 53, 0.25)',
        'glow-accent': '0 0 40px rgba(123, 47, 255, 0.25)',
        'card': '0 4px 24px rgba(0, 0, 0, 0.4)',
      },
      backgroundImage: {
        'gradient-radial': 'radial-gradient(var(--tw-gradient-stops))',
        'gradient-hero': 'radial-gradient(ellipse at 50% 0%, rgba(0,212,255,0.15) 0%, transparent 60%)',
        'gradient-card': 'linear-gradient(135deg, rgba(0,212,255,0.05) 0%, transparent 100%)',
      },
      animation: {
        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'float': 'float 6s ease-in-out infinite',
        'radar': 'radar 2s linear infinite',
        'fade-up': 'fadeUp 0.6s ease-out forwards',
      },
      keyframes: {
        float: {
          '0%, 100%': { transform: 'translateY(0)' },
          '50%': { transform: 'translateY(-12px)' },
        },
        radar: {
          '0%': { transform: 'scale(0)', opacity: '0.8' },
          '100%': { transform: 'scale(2.5)', opacity: '0' },
        },
        fadeUp: {
          '0%': { opacity: '0', transform: 'translateY(24px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
      },
    },
  },
  plugins: [],
};

export default config;
