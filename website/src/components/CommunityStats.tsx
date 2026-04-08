'use client';

import { useEffect, useRef, useState } from 'react';

function useCountUp(target: number, duration = 2000, start = false) {
  const [count, setCount] = useState(0);

  useEffect(() => {
    if (!start) return;
    let startTime: number | null = null;
    const step = (timestamp: number) => {
      if (!startTime) startTime = timestamp;
      const progress = Math.min((timestamp - startTime) / duration, 1);
      setCount(Math.floor(progress * target));
      if (progress < 1) requestAnimationFrame(step);
    };
    requestAnimationFrame(step);
  }, [target, duration, start]);

  return count;
}

function StatCard({
  value,
  label,
  suffix = '',
  color,
  started,
}: {
  value: number;
  label: string;
  suffix?: string;
  color: string;
  started: boolean;
}) {
  const count = useCountUp(value, 2200, started);

  const formatNumber = (n: number) => {
    if (n >= 1_000_000) return (n / 1_000_000).toFixed(1) + 'M';
    if (n >= 1_000) return (n / 1_000).toFixed(0) + 'K';
    return n.toString();
  };

  return (
    <div className="text-center px-8 py-6">
      <div
        className="font-rajdhani text-5xl md:text-6xl font-bold mb-2"
        style={{ color }}
      >
        {formatNumber(count)}
        {suffix}
      </div>
      <div className="text-text-secondary text-sm font-medium">{label}</div>
    </div>
  );
}

export default function CommunityStats() {
  const [started, setStarted] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting) {
          setStarted(true);
          observer.disconnect();
        }
      },
      { threshold: 0.3 }
    );
    if (ref.current) observer.observe(ref.current);
    return () => observer.disconnect();
  }, []);

  const stats = [
    { value: 500000, label: 'Aktive Nutzer', color: '#00D4FF' },
    { value: 2000000, label: 'Community-Meldungen', color: '#FF6B35' },
    { value: 48, label: 'Länder weltweit', color: '#7B2FFF' },
    { value: 98, label: 'Genauigkeitsrate', suffix: '%', color: '#00E676' },
  ];

  return (
    <section id="community" className="py-24 relative" ref={ref}>
      <div className="max-w-6xl mx-auto px-6">
        {/* Header */}
        <div className="text-center mb-12">
          <span className="inline-block text-xs font-bold tracking-widest text-primary uppercase mb-4">
            Zahlen & Fakten
          </span>
          <h2 className="font-rajdhani text-4xl md:text-5xl font-bold text-text-primary mb-4">
            Die Community spricht
          </h2>
          <p className="text-text-secondary text-lg max-w-xl mx-auto">
            RadarFlow wächst mit jeder Fahrt. Schließe dich der Community an und mach die Straßen sicherer.
          </p>
        </div>

        {/* Stats grid */}
        <div className="relative bg-card rounded-3xl border border-border overflow-hidden">
          {/* Background glow */}
          <div className="absolute top-0 left-1/2 -translate-x-1/2 w-96 h-32 bg-primary/5 blur-3xl" />

          <div className="grid grid-cols-2 md:grid-cols-4 divide-x divide-y md:divide-y-0 divide-border">
            {stats.map((stat) => (
              <StatCard key={stat.label} {...stat} started={started} />
            ))}
          </div>
        </div>

        {/* Testimonial */}
        <div className="mt-12 grid grid-cols-1 md:grid-cols-3 gap-6">
          {[
            {
              quote:
                '"Endlich eine Blitzer-App, die modern aussieht und wirklich funktioniert. Seit RadarFlow kein einziges Bußgeld mehr."',
              name: 'Markus T.',
              role: 'täglich 80km pendeln',
              stars: 5,
            },
            {
              quote:
                '"Die Community ist unglaublich aktiv. Innerhalb von Sekunden nach meiner Meldung wurde sie bestätigt."',
              name: 'Sarah K.',
              role: 'Außendienst, Deutschland',
              stars: 5,
            },
            {
              quote:
                '"Waze war gestern. RadarFlow hat das beste Interface und die zuverlässigsten Warnungen die ich kenne."',
              name: 'Tobias R.',
              role: 'Uber-Fahrer, Berlin',
              stars: 5,
            },
          ].map((t, i) => (
            <div
              key={i}
              className="bg-card rounded-2xl border border-border p-6"
            >
              <div className="flex gap-1 mb-4">
                {Array(t.stars)
                  .fill(0)
                  .map((_, j) => (
                    <span key={j} className="text-yellow-400">★</span>
                  ))}
              </div>
              <p className="text-text-secondary text-sm leading-relaxed mb-4 italic">
                {t.quote}
              </p>
              <div>
                <div className="font-semibold text-text-primary text-sm">{t.name}</div>
                <div className="text-text-hint text-xs">{t.role}</div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
