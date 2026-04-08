import { Zap } from 'lucide-react';

export default function Footer() {
  const year = new Date().getFullYear();

  return (
    <footer className="border-t border-border bg-surface/50">
      <div className="max-w-6xl mx-auto px-6 py-12">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8 mb-12">
          {/* Brand */}
          <div className="md:col-span-1">
            <div className="flex items-center gap-2 mb-4">
              <div className="w-8 h-8 rounded-full bg-background border border-primary/50 flex items-center justify-center">
                <Zap size={16} className="text-primary" />
              </div>
              <span
                className="text-xl font-bold font-rajdhani tracking-wide"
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
            <p className="text-text-secondary text-sm leading-relaxed">
              Die nächste Generation der Blitzer-Apps. Community-basiert, kostenlos, modern.
            </p>
          </div>

          {/* Links: App */}
          <div>
            <h4 className="font-semibold text-text-primary mb-4 text-sm uppercase tracking-wider">
              App
            </h4>
            <ul className="space-y-3">
              {['Features', 'Download', 'Changelog', 'Roadmap'].map((item) => (
                <li key={item}>
                  <a
                    href="#"
                    className="text-text-secondary hover:text-primary text-sm transition-colors"
                  >
                    {item}
                  </a>
                </li>
              ))}
            </ul>
          </div>

          {/* Links: Community */}
          <div>
            <h4 className="font-semibold text-text-primary mb-4 text-sm uppercase tracking-wider">
              Community
            </h4>
            <ul className="space-y-3">
              {['Discord', 'Blog', 'Meldungen', 'Partnerschaften'].map((item) => (
                <li key={item}>
                  <a
                    href="#"
                    className="text-text-secondary hover:text-primary text-sm transition-colors"
                  >
                    {item}
                  </a>
                </li>
              ))}
            </ul>
          </div>

          {/* Links: Legal */}
          <div>
            <h4 className="font-semibold text-text-primary mb-4 text-sm uppercase tracking-wider">
              Rechtliches
            </h4>
            <ul className="space-y-3">
              {['Datenschutz', 'Nutzungsbedingungen', 'Impressum', 'Cookie-Einstellungen'].map(
                (item) => (
                  <li key={item}>
                    <a
                      href="#"
                      className="text-text-secondary hover:text-primary text-sm transition-colors"
                    >
                      {item}
                    </a>
                  </li>
                )
              )}
            </ul>
          </div>
        </div>

        {/* Bottom bar */}
        <div className="pt-8 border-t border-divider flex flex-col md:flex-row items-center justify-between gap-4">
          <p className="text-text-hint text-sm">
            © {year} RadarFlow. Alle Rechte vorbehalten.
          </p>
          <div className="flex items-center gap-6">
            {/* Social links */}
            {[
              {
                name: 'Twitter/X',
                href: '#',
                icon: (
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z" />
                  </svg>
                ),
              },
              {
                name: 'GitHub',
                href: '#',
                icon: (
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M12 2C6.477 2 2 6.484 2 12.017c0 4.425 2.865 8.18 6.839 9.504.5.092.682-.217.682-.483 0-.237-.008-.868-.013-1.703-2.782.605-3.369-1.343-3.369-1.343-.454-1.158-1.11-1.466-1.11-1.466-.908-.62.069-.608.069-.608 1.003.07 1.531 1.032 1.531 1.032.892 1.53 2.341 1.088 2.91.832.092-.647.35-1.088.636-1.338-2.22-.253-4.555-1.113-4.555-4.951 0-1.093.39-1.988 1.029-2.688-.103-.253-.446-1.272.098-2.65 0 0 .84-.27 2.75 1.026A9.564 9.564 0 0112 6.844c.85.004 1.705.115 2.504.337 1.909-1.296 2.747-1.027 2.747-1.027.546 1.379.202 2.398.1 2.651.64.7 1.028 1.595 1.028 2.688 0 3.848-2.339 4.695-4.566 4.943.359.309.678.92.678 1.855 0 1.338-.012 2.419-.012 2.747 0 .268.18.58.688.482A10.019 10.019 0 0022 12.017C22 6.484 17.522 2 12 2z" />
                  </svg>
                ),
              },
            ].map((social) => (
              <a
                key={social.name}
                href={social.href}
                className="text-text-hint hover:text-primary transition-colors"
                aria-label={social.name}
              >
                {social.icon}
              </a>
            ))}
          </div>
        </div>
      </div>
    </footer>
  );
}
