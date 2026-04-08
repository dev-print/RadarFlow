export default function HowItWorks() {
  const steps = [
    {
      number: '01',
      title: 'App laden & starten',
      description:
        'Lade RadarFlow kostenlos aus dem App Store oder Google Play. Kein Account erforderlich — direkt loslegen.',
      icon: '📱',
      color: '#00D4FF',
    },
    {
      number: '02',
      title: 'Fahre und werde gewarnt',
      description:
        'Die App erkennt deinen Standort und warnt dich in Echtzeit vor Blitzern und Gefahren der Community.',
      icon: '🚗',
      color: '#FF6B35',
    },
    {
      number: '03',
      title: 'Melde & hilf der Community',
      description:
        'Siehst du einen Blitzer oder eine Gefahr? Ein Tipper reicht — deine Meldung hilft Tausenden anderen Fahrern.',
      icon: '🚨',
      color: '#7B2FFF',
    },
  ];

  return (
    <section id="so-funktionierts" className="py-24 relative">
      {/* Background accent */}
      <div className="absolute inset-0 bg-gradient-radial from-accent/5 via-transparent to-transparent pointer-events-none" />

      <div className="max-w-6xl mx-auto px-6">
        {/* Header */}
        <div className="text-center mb-16">
          <span className="inline-block text-xs font-bold tracking-widest text-accent uppercase mb-4">
            In 3 Schritten
          </span>
          <h2 className="font-rajdhani text-4xl md:text-5xl font-bold text-text-primary mb-4">
            So einfach funktioniert es
          </h2>
          <p className="text-text-secondary text-lg max-w-xl mx-auto">
            Keine Einrichtung, keine Komplexität. RadarFlow ist in Sekunden einsatzbereit.
          </p>
        </div>

        {/* Steps */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-8 relative">
          {/* Connector line (desktop) */}
          <div className="hidden md:block absolute top-16 left-1/6 right-1/6 h-px bg-gradient-to-r from-transparent via-border to-transparent" />

          {steps.map((step, index) => (
            <div key={step.number} className="relative flex flex-col items-center text-center">
              {/* Number + Icon */}
              <div className="relative mb-6">
                {/* Outer ring */}
                <div
                  className="w-32 h-32 rounded-full flex items-center justify-center"
                  style={{
                    background: `radial-gradient(circle, ${step.color}15, transparent 70%)`,
                    border: `1px solid ${step.color}30`,
                  }}
                >
                  {/* Inner circle */}
                  <div
                    className="w-20 h-20 rounded-full flex items-center justify-center text-4xl"
                    style={{
                      background: `radial-gradient(circle, ${step.color}20, ${step.color}08)`,
                      border: `2px solid ${step.color}60`,
                    }}
                  >
                    {step.icon}
                  </div>
                </div>

                {/* Step number badge */}
                <div
                  className="absolute -top-2 -right-2 w-8 h-8 rounded-full flex items-center justify-center text-xs font-bold text-background"
                  style={{ backgroundColor: step.color }}
                >
                  {index + 1}
                </div>
              </div>

              <h3 className="font-rajdhani text-2xl font-bold text-text-primary mb-3">
                {step.title}
              </h3>
              <p className="text-text-secondary text-sm leading-relaxed max-w-xs">
                {step.description}
              </p>

              {/* Connector arrow (mobile) */}
              {index < steps.length - 1 && (
                <div className="md:hidden mt-8 text-text-hint text-2xl">↓</div>
              )}
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
