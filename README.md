# BConnect AI

**Tagline:** Connect. Create. Grow.  
**Phase:** Phase 1 – Application Foundation, Responsive UI/UX, Accessibility, Navigation, and Guided Onboarding.

BConnect AI is an inclusive, offline-capable Flutter Web Progressive Web Application (PWA) — with Android and iOS project targets configured — designed for first-time business owners, rural and women entrepreneurs, local vendors, and users with limited digital or financial literacy.

---

## Implemented Phase 1 Features

### 1. Visual Design System & Accessibility
- Centralised Material 3 theme (`lib/app/theme/app_theme.dart`, `lib/app/theme/app_tokens.dart`) using the BConnect AI palette (`#087F8C` Primary Teal, `#07575B` Dark Teal, `#E6F5F4` Light Teal, `#F7FAFC` Background, `#FFFFFF` Surface, `#1E293B` Primary Text, `#475569` Secondary Text, `#16A34A` Success, `#D97706` Warning, `#DC2626` Error, `#E2E8F0` Border) with accessible contrast pairings (`#166534`, `#92400E`, `#991B1B` on tinted badges).
- Bundled offline fonts in `assets/fonts/`: `Inter.ttf` (English) and `NotoSansTamil.ttf` (Tamil).
- Minimum `48x48` logical pixel touch targets (`56px` height in Guided Mode), `Semantics` labels, visible keyboard focus borders, text scaling (`1.0x`, `1.15x`, `1.3x` + system text scaler), reduced-motion support, and confirmation dialogs before destructive actions.
- Prominent Microphone and Read-Aloud controls that explicitly state Phase 1 unavailability without simulating voice recognition.

### 2. Regional Language Support (English & தமிழ்)
- Complete ARB localisation in `lib/l10n/app_en.arb` and `lib/l10n/app_ta.arb` generated via `flutter gen-l10n`.
- Immediate language switching from the Welcome screen, Onboarding Step 1, or Settings, persisted locally.

### 3. Welcome & 10-Step Guided Onboarding
- **Welcome Screen (`lib/features/welcome/welcome_screen.dart`):** Branding, tagline, language toggle, and prominent Get Started button.
- **Guided Onboarding (`lib/features/onboarding/onboarding_screen.dart`):** One question at a time with progress bar, adaptive step skipping (skips Business Idea entry when user is still looking for an idea), manual location entry (no GPS permission required), INR budget ranges + custom input, Guided vs. Standard mode selection, Review Profile with per-field editing, and automatic progress persistence if interrupted.

### 4. Responsive Navigation & Dual Modes
- `GoRouter` (`lib/app/router/app_router.dart`) with `StatefulShellRoute.indexedStack` preserving module state across tab switches, browser refresh, and browser back navigation.
- **Mobile (`< 768px`):** Bottom `NavigationBar` with 5 labelled destinations (`Home`, `Network`, `Progress`, `Grow`, `Earnings`).
- **Tablet (`768px–1023px`):** `NavigationRail`.
- **Desktop (`>= 1024px`):** Left navigation sidebar (`248px`).
- **Guided Mode vs. Standard Mode:** Same underlying data with simplified layout and larger controls in Guided Mode, and expanded filters, reminders, and `fl_chart` monthly bar chart in Standard Mode.

### 5. Five Core Modules + Profile, Settings, Help
1. **My Business (`lib/features/home/home_screen.dart`, `stage_detail_screen.dart`):** Personalised greeting, rule-based Next Recommended Step (explicitly labelled Phase 1 basic guidance), Business Overview, 10-stage Business Journey roadmap with editable statuses and personal notes, and Ask BConnect AI preview entry point.
2. **My Network (`lib/features/network/network_screen.dart`):** 10 network categories, search, location filter (Standard Mode), saved connections filter, and explicitly labelled demonstration records.
3. **My Progress (`lib/features/progress/progress_screen.dart`):** Real task-based progress calculation, active/completed task filters, add/edit/complete/delete tasks with confirmation, and completed-stage milestones.
4. **Grow My Business (`lib/features/strategies/strategies_screen.dart`):** 6 phase-wise strategy categories with educational sample strategies, actionable steps, estimated INR budgets, save and completion toggles.
5. **My Earnings (`lib/features/finance/earnings_screen.dart`):** Deterministic `FinancialCalculationService` calculating Money Earned, Money Spent, and Money Remaining (recorded cash surplus, explicitly distinguished from accounting profit), add/edit/delete transactions with validation, filters, and monthly `fl_chart` bar chart in Standard Mode.
6. **Business Profile, Settings & Help:** Shared `BusinessProfile` across all modules, accessibility & data reset controls with privacy notice, and plain-language business terminology guide.

---

## Project Architecture

```text
lib/
  main.dart
  app/
    app.dart
    router/
      app_router.dart
      app_shell.dart
    theme/
      app_theme.dart
      app_tokens.dart
  core/
    models/          # Strongly typed models with JSON serialization
    providers/       # Riverpod Notifier & Provider state management
    services/        # Future AI/RAG/STT/TTS interfaces, FinancialCalculationService, DemoDataProvider
    storage/         # AppStorageRepository & SharedPreferences LocalStorageService
    utils/           # CurrencyFormatter (INR), StageL10nHelper
    widgets/         # Accessible reusable UI components
  features/
    welcome/
    onboarding/
    home/
    network/
    progress/
    strategies/
    finance/
    business_profile/
    settings/
  l10n/              # app_en.arb, app_ta.arb, generated AppLocalizations
```

---

## Installation & Execution

### Prerequisites
- Flutter SDK `3.38.5` (stable) or compatible, Dart `3.10.4`

### Run Locally
```bash
flutter pub get
flutter gen-l10n
flutter run -d chrome
```

### Run Verification & Production Web Build
```bash
dart format .
flutter analyze
flutter test
flutter build web --release
```

### Serve Production PWA Locally
```bash
python -m http.server 8080 -d build/web
```
Open `http://localhost:8080` in a modern browser (PWA installation and service worker caching require `localhost` or HTTPS).

---

## Testing Results (Observed)

- `flutter analyze`: **0 issues found**.
- `flutter test`: **9/9 tests passed** (`test/services_test.dart` and `test/app_widget_test.dart`), covering:
  - Deterministic financial calculations and monthly breakdowns
  - Rule-based guidance stage recommendations
  - INR currency formatting
  - `LocalStorageService` round-trip persistence
  - Welcome screen English/Tamil switching
  - Responsive layout and 5-module navigation across `320px`, `390px`, `768px`, `1024px`, and `1440px` widths with zero overflow exceptions
- `flutter build web --release`: **Succeeded** (`build/web/main.dart.js` 3.47 MB, `flutter_service_worker.js`, `flutter_bootstrap.js`, `manifest.json`).

---

## Known Limitations (Phase 1)

- **No Live AI / Voice:** AI responses, Speech-to-Text, and Text-to-Speech are interface stubs only and clearly report Phase 1 unavailability.
- **Demonstration Network & Strategy Content:** Network recommendations and growth strategies use static, explicitly labelled demonstration/educational records.
- **Browser Local Storage:** Business data is stored unencrypted in `SharedPreferences` (`localStorage` on web) on the current device only.
- **Live Browser Inspection:** Automated Chrome DevTools inspection could not connect because Chrome remote debugging (`DevToolsActivePort`) was not enabled in the environment; responsive UI verification was performed via Flutter widget tests across 5 viewport widths.

---

## Phase 2 Recommendations

1. **Backend & Auth:** Connect `AppStorageRepository` to Supabase PostgreSQL + Supabase Authentication and FastAPI endpoints.
2. **AI Orchestration & RAG:** Implement `AICentralOrchestrator`, specialised agents, and `RagRetrievalService` backed by Gemini LLM and Supabase `pgvector`.
3. **Regional Voice:** Implement `SpeechToTextService` and `TextToSpeechService` for Tamil and additional Indian regional languages.
4. **Live Business Discovery:** Implement `LocationDiscoveryService` for verified local suppliers, mentors, and government schemes.
5. **Web Performance:** Consider `--wasm` build testing and deferred loading for `fl_chart` to further reduce initial JS payload for low-end smartphones.
