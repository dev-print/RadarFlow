'use client';

import { useState, useEffect } from 'react';
import { Zap } from 'lucide-react';

export default function Header() {
  const [scrolled, setScrolled] = useState(false);

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 20);
    window.addEventListener('scroll', onScroll);
    return () => window.removeEventListener('scroll', onScroll);
  }, []);

  return (
    <header
      className={`fixed top-0 left-0 right-0 z-50 transition-all duration-300 ${
        scrolled
          ? 'bg-surface/90 backdrop-blur-xl border-b border-border'
          : 'bg-transparent'
      }`}
    >
      <div className="max-w-6xl mx-auto px-6 h-16 flex items-center justify-between">
        {/* Logo */}
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 rounded-full bg-surface border border-primary/50 flex items-center justify-center">
            <Zap size={16} className="text-primary" />
          </div>
          <span
            className="text-xl font-bold font-rajdhani tracking-wide text-gradient-primary"
            style={{
              background: 'linear-gradient(135deg, #00D4FF, #7B2FFF)',
              WebkitBackgroundClip: 'text',
              WebkitTextFillColor: 'transparent',
              backgroundClip: 'text',
            }}
          >
            RadarFlow
          </span>
        </div>

        {/* Nav */}
        <nav className="hidden md:flex items-center gap-8">
          {['Features', 'So funktionierts', 'Community', 'Download'].map((item) => (
            <a
              key={item}
              href={`#${item.toLowerCase().replace(/\s/g, '-').replace('ö', 'o')}`}
              className="text-text-secondary hover:text-text-primary text-sm font-medium transition-colors"
            >
              {item}
            </a>
          ))}
        </nav>

        {/* CTA */}
        <a
          href="#download"
          className="hidden md:inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-primary text-background text-sm font-bold hover:bg-primary-dark transition-colors"
        >
          <Zap size={14} />
          App laden
        </a>

        {/* Mobile menu hint */}
        <button className="md:hidden text-text-secondary hover:text-primary transition-colors">
          <svg width="22" height="22" fill="none" stroke="currentColor" strokeWidth="2">
            <path d="M4 6h14M4 12h14M4 18h14" />
          </svg>
        </button>
      </div>
    </header>
  );
}
