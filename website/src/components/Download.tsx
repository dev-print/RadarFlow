export default function Download() {
  return (
    <section id="download" className="py-24 relative overflow-hidden">
      {/* Background */}
      <div className="absolute inset-0 bg-gradient-radial from-primary/8 via-transparent to-transparent" />
      <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[800px] h-[400px] bg-primary/5 blur-[100px] rounded-full" />

      <div className="relative max-w-4xl mx-auto px-6 text-center">
        {/* Radar icon */}
        <div className="inline-flex items-center justify-center w-20 h-20 rounded-full bg-surface border border-border mb-8 relative">
          <div className="absolute inset-2 rounded-full border border-primary/30 animate-ping" />
          <div className="absolute inset-4 rounded-full border border-primary/50" />
          <svg
            width="28"
            height="28"
            viewBox="0 0 24 24"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2z"
              stroke="#00D4FF"
              strokeWidth="1.5"
              fill="none"
              opacity="0.4"
            />
            <path
              d="M12 6c-3.31 0-6 2.69-6 6s2.69 6 6 6 6-2.69 6-6"
              stroke="#00D4FF"
              strokeWidth="1.5"
              strokeLinecap="round"
              fill="none"
            />
            <circle cx="12" cy="12" r="2" fill="#00D4FF" />
          </svg>
        </div>

        <h2 className="font-rajdhani text-4xl md:text-6xl font-bold text-text-primary mb-6">
          Bereit zu fahren?
          <br />
          <span
            style={{
              background: 'linear-gradient(135deg, #00D4FF, #7B2FFF)',
              WebkitBackgroundClip: 'text',
              WebkitTextFillColor: 'transparent',
              backgroundClip: 'text',
            }}
          >
            RadarFlow ist kostenlos.
          </span>
        </h2>

        <p className="text-text-secondary text-lg mb-10 max-w-xl mx-auto">
          Keine versteckten Kosten. Keine Paywall. Kein Abo.
          Nur die beste Blitzer-App, die du je hattest.
        </p>

        {/* Download buttons */}
        <div className="flex flex-col sm:flex-row gap-4 justify-center mb-12">
          {/* App Store */}
          <a
            href="#"
            className="flex items-center gap-4 px-6 py-4 bg-surface border border-border rounded-2xl hover:border-primary/50 transition-all hover:shadow-glow-primary group"
          >
            <svg className="w-9 h-9 text-text-primary" viewBox="0 0 24 24" fill="currentColor">
              <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.8-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z" />
            </svg>
            <div className="text-left">
              <div className="text-xs text-text-secondary">Laden im</div>
              <div className="font-bold text-text-primary text-base">App Store</div>
            </div>
          </a>

          {/* Google Play */}
          <a
            href="#"
            className="flex items-center gap-4 px-6 py-4 bg-surface border border-border rounded-2xl hover:border-primary/50 transition-all hover:shadow-glow-primary group"
          >
            <svg className="w-9 h-9" viewBox="0 0 24 24" fill="none">
              <path d="M3.18 23.76c.33.19.69.24 1.05.14l12.76-7.37-2.9-2.9-10.91 10.13z" fill="#EA4335" />
              <path d="M20.47 10.39L17.7 8.77l-3.23 3.23 3.23 3.23 2.8-1.63c.8-.46.8-1.68-.03-2.21z" fill="#FBBC04" />
              <path d="M1.93.53C1.65.85 1.5 1.31 1.5 1.9v20.2c0 .59.15 1.05.43 1.36l.07.07L13.57 12v-.27L2 .46l-.07.07z" fill="#4285F4" />
              <path d="M14.86 7.53L3.18.24C2.82.14 2.46.19 2.13.38L13.57 11.82l1.29-1.29-2-3z" fill="#34A853" />
            </svg>
            <div className="text-left">
              <div className="text-xs text-text-secondary">Jetzt bei</div>
              <div className="font-bold text-text-primary text-base">Google Play</div>
            </div>
          </a>
        </div>

        {/* Trust badges */}
        <div className="flex flex-wrap gap-6 justify-center text-sm text-text-secondary">
          {[
            '✓ 100% kostenlos',
            '✓ Keine Anmeldung nötig',
            '✓ Kein In-App-Kauf',
            '✓ DSGVO-konform',
          ].map((item) => (
            <span key={item} className="flex items-center gap-1">
              {item}
            </span>
          ))}
        </div>
      </div>
    </section>
  );
}
