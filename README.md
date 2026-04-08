# RadarFlow

> The next generation of speed camera & navigation apps. Community-powered, real-time, free.

## What is RadarFlow?

RadarFlow is a mobile-first, community-based navigation and traffic app combining:
- **Real-time speed camera warnings** reported by the community
- **Modern navigation** with turn-by-turn directions
- **Community validation** — confirm or deny reports with a single tap

## Monorepo Structure

```
RadarFlow/
├── app/       # Flutter mobile app (iOS + Android)
├── website/   # Next.js 14 marketing website
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Mobile | Flutter (Dart) |
| Maps | OpenStreetMap via flutter_map |
| State | Riverpod |
| Navigation | GoRouter |
| Backend | Firebase (Firestore, Auth, FCM) |
| Website | Next.js 14 + Tailwind CSS |

## Design

RadarFlow uses a futuristic dark UI:

| Token | Value |
|-------|-------|
| Background | `#0A0E17` |
| Primary | `#00D4FF` |
| Warning | `#FF6B35` |
| Accent | `#7B2FFF` |
| Font | Rajdhani |

## Getting Started

### Mobile App

```bash
cd app
flutter pub get
flutter run
```

> **Note:** You need to add your own `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) from Firebase Console, and replace `lib/firebase_options.dart` with your generated options via `flutterfire configure`.

### Website

```bash
cd website
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

## Firebase Setup

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable **Firestore**, **Authentication** (anonymous), and **Cloud Messaging**
3. Run `flutterfire configure` inside the `app/` directory
4. Apply Firestore security rules from `firebase/firestore.rules`

## Platform Support

| Platform | Status |
|----------|--------|
| Android | Supported |
| iOS | Supported |
| iPad (GPS) | Supported |
| Web/Desktop | Not supported |
