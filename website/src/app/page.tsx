import Header from '@/components/Header';
import Hero from '@/components/Hero';
import Features from '@/components/Features';
import HowItWorks from '@/components/HowItWorks';
import CommunityStats from '@/components/CommunityStats';
import Download from '@/components/Download';
import Footer from '@/components/Footer';

export default function Home() {
  return (
    <main className="min-h-screen bg-background overflow-hidden">
      <Header />
      <Hero />
      <Features />
      <HowItWorks />
      <CommunityStats />
      <Download />
      <Footer />
    </main>
  );
}
