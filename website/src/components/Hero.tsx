'use client';

import { useEffect, useRef } from 'react';
import { ArrowDown, Shield, Zap, Users } from 'lucide-react';

export default function Hero() {
  return (
    <section
      id="hero"
      className="relative min-h-screen flex flex-col items-center justify-center pt-16 overflow-hidden"
    >
      {/* Background grid */}
      <div className="absolute inset-0 bg-grid opacity-40 pointer-events-none" />

      {/* Hero glow */}
      <div className="absolute top-1/4 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[600px] h-[600px] rounded-full bg-gradient-radial from-primary/10 via-primary/5 to-transparent pointer-events-none" />
      <div className="absolute top-1/3 left-1/4 w-[300px] h-[300px] rounded-full bg-gradient-radial from-accent/10 to-transparent pointer-events-none" />

      <div className="relative z-10 max-w-6xl mx-auto px-6 flex flex-col lg:flex-row items-center gap-16">
        {/* Left: Text */}
        <div className="flex-1 text-center lg:text-left">
          {/* Badge */}
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-surface border border-border text-xs text-text-secondary mb-6">
            <span className="w-1.5 h-1.5 rounded-full bg-success animate-pulse" />
            Jetzt kostenlos verfügbar
          </div>

          {/* Headline */}
          <h1 className="font-rajdhani text-5xl md:text-6xl lg:text-7xl font-bold leading-tight mb-6">
            <span
              style={{
                background: 'linear-gradient(135deg, #E8F4FD 30%, #00D4FF)',
                WebkitBackgroundClip: 'text',
                WebkitTextFillColor: 'transparent',
                backgroundClip: 'text',
              }}
            >
              Die nächste
              <br />
              Generation
            </span>
            <br />
            <span
              style={{
                background: 'linear-gradient(135deg, #FF6B35, #FF3D71)',
                WebkitBackgroundClip: 'text',
                WebkitTextFillColor: 'transparent',
                backgroundClip: 'text',
              }}
            >
              der Blitzer-Apps.
            </span>
          </h1>

          <p className="text-text-secondary text-lg md:text-xl leading-relaxed mb-8 max-w-xl mx-auto lg:mx-0">
            Echtzeit-Warnungen von der Community. Moderne Navigation.
            Kostenlos für immer. Hör auf, Bußgelder zu zahlen.
          </p>

          {/* CTA Buttons */}
          <div className="flex flex-col sm:flex-row gap-4 justify-center lg:justify-start mb-12">
            <a
              href="#download"
              className="flex items-center justify-center gap-2 px-6 py-3.5 rounded-xl bg-primary text-background font-bold text-base hover:bg-primary-dark transition-all hover:shadow-glow-primary"
            >
              <svg className="w-5 h-5" viewBox="0 0 24 24" fill="currentColor">
                <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.8-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z" />
              </svg>
              App Store
            </a>
            <a
              href="#download"
              className="flex items-center justify-center gap-2 px-6 py-3.5 rounded-xl bg-surface border border-border text-text-primary font-bold text-base hover:border-primary/50 transition-all"
            >
              <svg className="w-5 h-5" viewBox="0 0 24 24" fill="currentColor">
                <path d="M3.18 23.76c.33.19.69.24 1.05.14l12.76-7.37-2.9-2.9-10.91 10.13zM20.47 10.39L17.7 8.77l-3.23 3.23 3.23 3.23 2.8-1.63c.8-.46.8-1.68-.03-2.21zM1.93.53C1.65.85 1.5 1.31 1.5 1.9v20.2c0 .59.15 1.05.43 1.36l.07.07L13.57 12v-.27L2 .46l-.07.07zM14.86 7.53L3.18.24C2.82.14 2.46.19 2.13.38L13.57 11.82l1.29-1.29-2-3z" />
              </svg>
              Google Play
            </a>
          </div>

          {/* Stats row */}
          <div className="flex gap-8 justify-center lg:justify-start">
            {[
              { icon: Users, value: '500K+', label: 'Nutzer' },
              { icon: Shield, value: '2M+', label: 'Meldungen' },
              { icon: Zap, value: '98%', label: 'Genauigkeit' },
            ].map(({ icon: Icon, value, label }) => (
              <div key={label} className="text-center">
                <div className="flex items-center gap-1.5 justify-center">
                  <Icon size={14} className="text-primary" />
                  <span className="font-rajdhani font-bold text-xl text-text-primary">{value}</span>
                </div>
                <span className="text-xs text-text-secondary">{label}</span>
              </div>
            ))}
          </div>
        </div>

        {/* Right: App mockup */}
        <div className="flex-shrink-0 relative">
          <AppMockup />
        </div>
      </div>

      {/* Scroll indicator */}
      <a
        href="#features"
        className="absolute bottom-8 left-1/2 -translate-x-1/2 flex flex-col items-center gap-2 text-text-hint animate-bounce"
      >
        <span className="text-xs">Mehr entdecken</span>
        <ArrowDown size={16} />
      </a>
    </section>
  );
}

function AppMockup() {
  return (
    <div className="relative w-[280px] h-[560px]">
      {/* Glow behind phone */}
      <div className="absolute inset-0 -m-8 rounded-full bg-gradient-radial from-primary/15 via-primary/5 to-transparent animate-pulse-slow" />

      {/* Phone frame */}
      <div className="relative w-full h-full rounded-[40px] bg-surface border-2 border-border overflow-hidden shadow-card">
        {/* Status bar */}
        <div className="absolute top-0 left-0 right-0 h-10 bg-background/80 flex items-center justify-between px-6 z-10">
          <span className="text-xs text-text-secondary font-medium">9:41</span>
          <div className="w-20 h-4 bg-surface rounded-full" />
          <div className="flex gap-1 items-center">
            <div className="w-3 h-2 border border-text-secondary/50 rounded-sm" />
          </div>
        </div>

        {/* Map background (simulated dark map) */}
        <div className="absolute inset-0 bg-[#0D1320]">
          {/* Grid lines simulating map */}
          <svg className="absolute inset-0 w-full h-full opacity-20" xmlns="http://www.w3.org/2000/svg">
            <defs>
              <pattern id="mapgrid" width="40" height="40" patternUnits="userSpaceOnUse">
                <path d="M 40 0 L 0 0 0 40" fill="none" stroke="#243147" strokeWidth="1" />
              </pattern>
            </defs>
            <rect width="100%" height="100%" fill="url(#mapgrid)" />
            {/* Road lines */}
            <line x1="0" y1="280" x2="280" y2="280" stroke="#1A2A40" strokeWidth="8" />
            <line x1="140" y1="0" x2="140" y2="560" stroke="#1A2A40" strokeWidth="6" />
            <line x1="0" y1="180" x2="280" y2="380" stroke="#172030" strokeWidth="4" />
            <line x1="0" y1="380" x2="280" y2="180" stroke="#172030" strokeWidth="3" />
          </svg>

          {/* Route line */}
          <svg className="absolute inset-0 w-full h-full" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M 140 500 Q 140 350 180 280 Q 220 210 140 140"
              fill="none"
              stroke="#00D4FF"
              strokeWidth="4"
              strokeLinecap="round"
              opacity="0.8"
            />
          </svg>

          {/* Radar marker: speed camera */}
          <div className="absolute" style={{ top: 180, left: 60 }}>
            <div className="relative w-10 h-10">
              <div className="absolute inset-0 rounded-full bg-warning/20 animate-ping" />
              <div className="absolute inset-1 rounded-full bg-surface border-2 border-warning flex items-center justify-center">
                <svg width="12" height="12" viewBox="0 0 24 24" fill="#FF6B35">
                  <path d="M20 8h-3V4H3c-1.1 0-2 .9-2 2v11h2c0 1.66 1.34 3 3 3s3-1.34 3-3h6c0 1.66 1.34 3 3 3s3-1.34 3-3h2v-5l-3-4zM6 18.5c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5zm13.5-9l1.96 2.5H17V9.5h2.5zm-1.5 9c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5z" />
                </svg>
              </div>
            </div>
          </div>

          {/* Another marker: police */}
          <div className="absolute" style={{ top: 260, left: 190 }}>
            <div className="relative w-8 h-8">
              <div className="absolute inset-0 rounded-full bg-blue-500/20" />
              <div className="absolute inset-1 rounded-full bg-surface border-2 border-blue-400 flex items-center justify-center">
                <div className="w-2 h-2 rounded-full bg-blue-400" />
              </div>
            </div>
          </div>

          {/* User location dot */}
          <div className="absolute" style={{ top: 480, left: 130 }}>
            <div className="relative w-5 h-5">
              <div className="absolute inset-0 rounded-full bg-primary/30 animate-ping" />
              <div className="absolute inset-1 rounded-full bg-primary border-2 border-white" />
            </div>
          </div>
        </div>

        {/* Speed HUD (bottom left) */}
        <div className="absolute bottom-20 left-4 w-16 h-16 rounded-full bg-surface border-2 border-primary flex flex-col items-center justify-center shadow-glow-primary">
          <span className="font-rajdhani font-bold text-lg text-text-primary leading-none">67</span>
          <span className="text-[9px] text-text-secondary">km/h</span>
        </div>

        {/* Warning banner */}
        <div className="absolute top-12 left-4 right-4 bg-warning/90 rounded-xl px-3 py-2 flex items-center gap-2">
          <div className="w-6 h-6 rounded-full bg-white/20 flex items-center justify-center flex-shrink-0">
            <svg width="12" height="12" viewBox="0 0 24 24" fill="white">
              <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z" />
            </svg>
          </div>
          <div>
            <p className="text-white font-bold text-xs">Blitzer in 300m</p>
            <p className="text-white/80 text-[10px]">Tempolimit: 50 km/h</p>
          </div>
        </div>

        {/* FAB */}
        <div className="absolute bottom-20 right-4 w-12 h-12 rounded-full bg-warning flex items-center justify-center shadow-glow-warning">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="white">
            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm5 11h-4v4h-2v-4H7v-2h4V7h2v4h4v2z" />
          </svg>
        </div>

        {/* Bottom nav */}
        <div className="absolute bottom-0 left-0 right-0 h-16 bg-surface/95 border-t border-border flex items-center justify-around px-4">
          {[
            { icon: '🗺', label: 'Karte', active: true },
            { icon: '👥', label: 'Community', active: false },
            { icon: '⚙', label: 'Einstellungen', active: false },
          ].map(({ icon, label, active }) => (
            <div key={label} className="flex flex-col items-center gap-1">
              <span className="text-base">{icon}</span>
              <span
                className={`text-[9px] font-medium ${
                  active ? 'text-primary' : 'text-text-hint'
                }`}
              >
                {label}
              </span>
            </div>
          ))}
        </div>
      </div>

      {/* Floating badges */}
      <div className="absolute -right-8 top-24 bg-surface border border-border rounded-xl px-3 py-2 shadow-card animate-float">
        <div className="flex items-center gap-2">
          <div className="w-2 h-2 rounded-full bg-success animate-pulse" />
          <span className="text-xs text-text-primary font-medium">Live Meldung</span>
        </div>
      </div>

      <div
        className="absolute -left-10 bottom-32 bg-surface border border-border rounded-xl px-3 py-2 shadow-card"
        style={{ animation: 'float 6s ease-in-out 1s infinite' }}
      >
        <div className="flex items-center gap-2">
          <span className="text-base">👍</span>
          <span className="text-xs text-text-primary font-medium">+124 bestätigt</span>
        </div>
      </div>
    </div>
  );
}
