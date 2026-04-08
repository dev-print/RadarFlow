import type { Metadata, Viewport } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'RadarFlow — Nächste Generation der Blitzer-Apps',
  description:
    'RadarFlow ist die kostenlose, community-basierte Navigations-App mit Echtzeit-Blitzerwarnungen. Verfügbar für iOS und Android.',
  keywords: [
    'Blitzer App',
    'Radarwarner',
    'Navigation',
    'Tempoüberwachung',
    'Community',
    'Kostenlos',
  ],
  openGraph: {
    title: 'RadarFlow — Nächste Generation der Blitzer-Apps',
    description:
      'Echtzeit-Warnungen, Community-Meldungen und moderne Navigation — kostenlos.',
    type: 'website',
    locale: 'de_DE',
  },
  robots: {
    index: true,
    follow: true,
  },
};

export const viewport: Viewport = {
  themeColor: '#0A0E17',
  colorScheme: 'dark',
  width: 'device-width',
  initialScale: 1,
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="de" className="dark">
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
      </head>
      <body className="bg-background text-text-primary antialiased">{children}</body>
    </html>
  );
}
