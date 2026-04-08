'use client';

import { Zap, Users, Navigation, Bell, Shield, Smartphone } from 'lucide-react';

const features = [
  {
    icon: Zap,
    title: 'Echtzeit-Warnungen',
    description:
      'Werde Sekunden vor Blitzern, Polizeikontrollen und Gefahrenstellen gewarnt. Kein Delay, kein Umweg.',
    color: '#FF6B35',
    glow: 'rgba(255,107,53,0.2)',
  },
  {
    icon: Users,
    title: 'Community-Power',
    description:
      'Millionen Fahrer melden und bestätigen Gefahren. Jede Meldung wird validiert — nur echte Daten.',
    color: '#00D4FF',
    glow: 'rgba(0,212,255,0.2)',
  },
  {
    icon: Navigation,
    title: 'Smarte Navigation',
    description:
      'Turn-by-turn Abbiegeanweisungen mit OpenStreetMap. Keine Abo-Kosten. Kostenlos für immer.',
    color: '#7B2FFF',
    glow: 'rgba(123,47,255,0.2)',
  },
  {
    icon: Bell,
    title: 'Push-Warnungen',
    description:
      'Erhalte proaktive Benachrichtigungen, bevor du in einen Blitzerbereich fährst — auch im Hintergrund.',
    color: '#FFD600',
    glow: 'rgba(255,214,0,0.2)',
  },
  {
    icon: Shield,
    title: 'Verifizierte Daten',
    description:
      'KI-gestütztes Validierungssystem filtert Falschmeldungen automatisch. Nur bestätigte Meldungen bleiben sichtbar.',
    color: '#00E676',
    glow: 'rgba(0,230,118,0.2)',
  },
  {
    icon: Smartphone,
    title: 'Minimale Ablenkung',
    description:
      'Klares, dunkles Interface, das speziell fürs Fahren entwickelt wurde. Große Schriften, ein Tipper pro Aktion.',
    color: '#00D4FF',
    glow: 'rgba(0,212,255,0.2)',
  },
];

export default function Features() {
  return (
    <section id="features" className="py-24 relative">
      <div className="max-w-6xl mx-auto px-6">
        {/* Section header */}
        <div className="text-center mb-16">
          <span className="inline-block text-xs font-bold tracking-widest text-primary uppercase mb-4">
            Was RadarFlow besonders macht
          </span>
          <h2 className="font-rajdhani text-4xl md:text-5xl font-bold text-text-primary mb-4">
            Mehr als nur ein Radarwarner
          </h2>
          <p className="text-text-secondary text-lg max-w-2xl mx-auto">
            RadarFlow kombiniert Navigation, Community und Echtzeit-Warnungen in einer App —
            ohne Kompromisse, ohne Bezahlschranke.
          </p>
        </div>

        {/* Feature grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {features.map((feature) => {
            const Icon = feature.icon;
            return (
              <div
                key={feature.title}
                className="group relative bg-card rounded-2xl p-6 border border-border hover:border-opacity-100 transition-all duration-300 cursor-default overflow-hidden"
                style={{
                  borderColor: 'rgba(36,49,71,1)',
                }}
                onMouseEnter={(e) => {
                  (e.currentTarget as HTMLElement).style.borderColor = feature.color + '50';
                  (e.currentTarget as HTMLElement).style.boxShadow = `0 0 30px ${feature.glow}`;
                }}
                onMouseLeave={(e) => {
                  (e.currentTarget as HTMLElement).style.borderColor = 'rgba(36,49,71,1)';
                  (e.currentTarget as HTMLElement).style.boxShadow = 'none';
                }}
              >
                {/* Background glow on hover */}
                <div
                  className="absolute top-0 left-0 w-full h-1 opacity-0 group-hover:opacity-100 transition-opacity duration-300 rounded-t-2xl"
                  style={{ background: feature.color }}
                />

                {/* Icon */}
                <div
                  className="w-12 h-12 rounded-xl flex items-center justify-center mb-4"
                  style={{ backgroundColor: feature.glow }}
                >
                  <Icon size={24} style={{ color: feature.color }} />
                </div>

                <h3 className="font-rajdhani text-xl font-bold text-text-primary mb-2">
                  {feature.title}
                </h3>
                <p className="text-text-secondary text-sm leading-relaxed">
                  {feature.description}
                </p>
              </div>
            );
          })}
        </div>
      </div>
    </section>
  );
}
