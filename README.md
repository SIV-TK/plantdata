# PlantGuard 🌿

AI-powered plant disease detection app built with Flutter.

## Features
- Live camera scanning simulation
- AI disease detection (6 diseases + healthy)
- Detailed treatment & prevention info
- Full scan history with timestamps
- Beautiful Material 3 UI

## Screens
1. **Home** — stats, instructions, recent scans
2. **Scanner** — animated live camera viewfinder
3. **Result** — full disease details, treatments, prevention
4. **History** — all past scans saved on device

---

## How to build the APK (step by step)

### Step 1 — Upload this project to GitHub
1. Go to github.com and sign in (or create free account)
2. Click **+** → **New repository**
3. Name it `plantguard` → click **Create repository**
4. Upload ALL files from this folder maintaining the folder structure

### Step 2 — Build on Codemagic (free)
1. Go to **codemagic.io**
2. Sign in with GitHub
3. Click **Add application** → select your `plantguard` repo
4. Choose **Flutter App**
5. Click **Start new build**
6. Wait ~10 minutes
7. Download **app-release.apk** from the Artifacts section

### Step 3 — Install on Android phone
1. Download the APK to your phone
2. Go to **Settings → Security → Install unknown apps**
3. Allow your browser/files app to install APKs
4. Open the downloaded APK and tap **Install**
5. Open **PlantGuard** from your app drawer ✅

---

## Project structure
```
plantguard/
├── lib/
│   ├── main.dart                    # App entry point & theme
│   ├── models/
│   │   ├── disease_result.dart      # Disease data model
│   │   └── history_provider.dart    # State management
│   └── screens/
│       ├── home_screen.dart         # Home tab
│       ├── scan_screen.dart         # Camera scanner
│       ├── result_screen.dart       # Disease result
│       └── history_screen.dart      # Scan history
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml
├── codemagic.yaml                   # Auto-build config
└── pubspec.yaml                     # Dependencies
```
