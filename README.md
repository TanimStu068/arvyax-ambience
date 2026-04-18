# 🌿 ArvyaX Ambience App

A calming mindfulness application for focus, relaxation, and emotional journaling. Built with Flutter following clean architecture principles.

## 📱 Screenshots

<table>
  <tr>
    <th>Home Screen</th>
    <th>Details Screen</th>
    <th>Player Screen</th>
  </tr>
  <tr>
    <td><img src="home_screen.png" width="200" height="400"></td>
    <td><img src="detail.png" width="200" height="400"></td>
    <td><img src="play.png" width="200" height="400"></td>
  </tr>
  <tr>
    <th>Reflection Screen</th>
    <th>Journal History</th>
    <th></th>
  </tr>
  <tr>
    <td><img src="reflection.png" width="200" height="400"></td>
    <td><img src="history.png" width="200" height="400"></td>
    <td></td>
  </tr>
</table>

## 🚀 How to Run the Project

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android/iOS emulator or physical device

### Steps

1. **Clone the repository**
```bash
git clone https://github.com/TanimStu068/arvyax-ambience.git
cd arvyax-ambience
Get dependencies

bash
flutter pub get
Run the app

bash
flutter run
Build APK (Android)

bash
flutter build apk --release
The APK will be generated at: build/app/outputs/flutter-apk/app-release.apk

📁 Architecture Explanation
Folder Structure
text
lib/
├── main.dart                 # App entry point
├── myapp.dart               # Main app widget with providers
│
├── models/                  # Data models
│   ├── ambience.dart        # Ambience model with JSON parsing
│   ├── journal_entry.dart   # Journal entry model with Hive adapter
│   └── session_state.dart   # Session state model
│
├── data/                    # Data layer
│   ├── repositories/        # Business logic
│   │   ├── ambience_repository.dart
│   │   └── journal_repository.dart
│   └── services/            # Services
│       ├── storage_service.dart   # Hive operations
│       └── audio_service.dart      # Audio playback
│
├── providers/               # State management (Provider)
│   ├── ambience_provider.dart     # Ambiences, search, filters
│   ├── journal_provider.dart      # Journal CRUD operations
│   ├── player_provider.dart       # Audio playback state
│   └── session_provider.dart      # Session timer & state
│
├── screens/                 # UI screens
│   ├── home_screen.dart           # Ambience library
│   ├── ambience_details_screen.dart
│   ├── player_screen.dart         # Session player
│   ├── reflection_screen.dart     # Post-session journal
│   └── journal_screen.dart        # Journal history
│
├── widgets/                 # Reusable UI components
│   ├── ambience_card.dart
│   ├── ambience_grid_widget.dart
│   ├── search_bar_widget.dart
│   ├── filter_chips_widget.dart
│   ├── mini_player.dart
│   ├── mood_selector.dart
│   ├── player_controls.dart
│   ├── player_header.dart
│   ├── player_breathing_animation.dart
│   ├── player_progress_bar.dart
│   ├── journal_card.dart
│   ├── journal_list.dart
│   ├── journal_empty_state.dart
│   ├── journal_detail_dialog.dart
│   ├── reflection_question.dart
│   ├── reflection_session_info.dart
│   ├── reflection_journal_input.dart
│   ├── reflection_save_button.dart
│   ├── ambience_tag_and_duration.dart
│   ├── ambience_description.dart
│   ├── ambience_sensory_recipe.dart
│   ├── ambience_start_button.dart
│   └── tag_chip.dart
│
├── theme/                   # App theming
│   └── app_theme.dart       # Light & dark theme definitions
│
└── utils/                   # Utilities
    ├── constants.dart
    └── helpers.dart

assets/
├── images/                  # 6 ambience images
│   ├── forest.jpg
│   ├── ocean.jpg
│   ├── night.jpg
│   ├── morning.jpg
│   ├── mountain.jpg
│   └── rain.jpg
├── audio/                   # Audio files
│   └── forest_ambience.mp3
├── data/                    # Static data
│   └── ambiences.json       # 6 ambiences configuration
└── icon/                    # App icon
    └── app_icon.png
State Management Approach
Provider is used for state management with a clean separation of concerns:

Provider	Responsibility
AmbienceProvider	Manages ambience list, filtering, search
JournalProvider	Handles CRUD operations for journal entries
PlayerProvider	Controls audio playback state
SessionProvider	Manages active session state and timer
Data Flow Diagram
text
┌─────────────┐
│  User Action │
└──────┬──────┘
       ▼
┌─────────────┐
│  UI Screen   │ ← Screens/Widgets
└──────┬──────┘
       ▼
┌─────────────┐
│  Provider    │ ← State Management (notifies listeners)
└──────┬──────┘
       ▼
┌─────────────┐
│  Repository  │ ← Business Logic
└──────┬──────┘
       ▼
┌─────────────┐
│   Service    │ ← Data Layer (Storage/Audio)
└──────┬──────┘
       ▼
┌─────────────┐
│  Hive/Assets │ ← Local Storage
└─────────────┘

Then: Provider notifies UI → UI rebuilds
How Data Flows (Example: Saving a Journal Entry)
text
1. User taps "Save Reflection" on ReflectionScreen
2. ReflectionScreen calls _saveReflection() 
3. Calls journalProvider.addEntry(entry)
4. JournalProvider calls journalRepository.saveEntry(entry)
5. JournalRepository calls storageService.saveJournalEntry(entry)
6. StorageService saves to Hive box
7. JournalProvider calls loadEntries() and notifyListeners()
8. UI updates with new entry
📦 Packages Used
Package	Purpose	Why Chosen
provider ^6.1.5	State management	Simple, lightweight, follows Flutter's reactive pattern, no boilerplate
hive + hive_flutter ^2.2.3	Local database	Fast, type-safe, perfect for small datasets, no SQL needed
audioplayers ^6.6.0	Audio playback	Reliable, supports multiple formats, good documentation, handles background audio
intl ^0.19.0	Date formatting	Standard Flutter package for localization and date formatting
uuid ^4.2.2	Unique ID generation	Ensures unique IDs for journal entries
equatable ^2.0.5	Value comparison	Simplifies state comparisons in Provider, reduces unnecessary rebuilds
flutter_staggered_grid_view ^0.7.0	Responsive grid	Creates beautiful, responsive ambience grid that works on all screen sizes
path_provider ^2.1.5	File paths	Required for Hive to find correct storage directory
flutter_launcher_icons ^0.13.1	App icon	Easy app icon generation for both Android and iOS
✨ Features Implemented
Core Features (100%)
✅ 6 ambiences loaded from local JSON

✅ Search bar with client-side filtering

✅ Tag filter chips (Focus, Calm, Sleep, Reset)

✅ Empty state with clear filters button

✅ Ambience details screen with hero image

✅ Sensory recipe chips

✅ Session player with play/pause

✅ Timer with seek bar (elapsed/total duration)

✅ Breathing animation (gradient pulse)

✅ End session with confirmation dialog

✅ Mini player (persists across Home & Details screens)

✅ Post-session reflection with mood selector

✅ Journal history with detail view

✅ Empty state for journal history

Persistence
✅ Journal entries saved locally with Hive

✅ Active session state restored on app restart

Bonus Features (Option 2)
✅ Dark mode support with theme tokens

🔄 User Journey
text
┌─────────────────────────────────────────────────────────────┐
│ 1. HOME SCREEN                                              │
│    Browse/Filter 6 ambiences → Tap an ambience              │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 2. AMBIENCE DETAILS SCREEN                                  │
│    Read description & sensory recipe → Tap Start Session    │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 3. PLAYER SCREEN                                            │
│    Listen to audio, breathing animation, timer              │
│    Play/Pause, progress bar, End Session                    │
│    (Mini Player appears when navigating away)               │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 4. REFLECTION SCREEN                                        │
│    Write journal → Select mood → Save                       │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 5. JOURNAL HISTORY SCREEN                                   │
│    View all reflections → Tap to read full entry            │
└─────────────────────────────────────────────────────────────┘
🎨 UI/UX Design Principles
Calm & Minimal: Apple-like simplicity with generous spacing

Consistent: Reusable widgets and theme tokens throughout

Responsive: Works on phones from 5" to 7" screens

Accessible: High contrast, readable fonts, dark mode support

⚠️ Trade-offs & Improvements
Current Trade-offs
Single audio file for all ambiences

Why: Assignment requirement only needed functional audio

Impact: Less immersive experience, all ambiences sound the same

Asset-based images and audio

Why: No backend needed, works completely offline

Impact: Cannot add new ambiences without app update

Client-side filtering only

Why: Only 6 ambiences, performance is fine

Impact: Would not scale to hundreds of ambiences

No cloud sync for journal entries

Why: Assignment only required local persistence

Impact: Journal entries are device-specific

Simple breathing animation only

Why: Assignment required only one subtle animation

Impact: Less variety in visual feedback

With 2 More Days, I Would Add:
Downloadable Content

Stream audio from CDN instead of bundling

Download additional ambience packs

Cache management for offline playback

Progressive loading of images

Advanced Analytics & Insights

Session statistics (total time, most used ambiences)

Mood tracking over time with beautiful charts

Export journal entries (JSON/CSV/PDF)

Weekly/monthly reflection summaries

Enhanced Player Experience

Multiple animation options (user selectable: breathing, pulse, wave, particle)

Custom timer duration (5, 10, 15, 30, 60 minutes)

Volume control for ambience vs guidance

Favorite ambiences feature

Social & Community Features

Share journal entries (anonymized, opt-in)

Daily mindfulness challenges

Achievement badges for streaks

Community ambience recommendations

Accessibility Improvements

Full VoiceOver/TalkBack support

Dynamic type throughout (respects system font size)

High contrast theme option

Haptic feedback for actions

Testing Suite

Unit tests for all providers (90%+ coverage)

Widget tests for all UI components

Integration tests for complete user journeys

Performance benchmark tests

Advanced Player Features

Sleep timer (fade out audio)

Background audio with notification controls

Equalizer for audio customization

Mix multiple ambience sounds

🧪 Testing
Run tests:
bash
# Run all tests
flutter test

# Run specific test file
flutter test test/providers/ambience_provider_test.dart
Manual Test Checklist:
App installs and opens without crashing

6 ambiences load from JSON

Search filters correctly

Tag chips filter correctly

Navigation works between all screens

Audio plays and loops during session

Timer counts down correctly

Breathing animation works smoothly

Mini player appears when leaving player screen

Mini player shows correct session info

End session shows confirmation dialog

Reflection screen saves journal entries

Mood selector updates correctly

Journal history displays saved entries

Tap journal entry shows full detail dialog

Dark mode follows system theme

App works on small and large screens

Session state restores after app restart

📱 Platform Support
Platform	Support	Notes
Android (API 21+)	✅ Fully supported	Tested on vivo Y1s (low-end)
iOS (12+)	✅ Fully supported	Requires iOS device for testing
Web	⚠️ Partial	Audio needs adjustment for web
🔧 Troubleshooting
Common Issues:
Issue: App crashes on older devices
Solution: Build release APK instead of debug:

bash
flutter build apk --release
Issue: Audio doesn't play
Solution: Check file paths in pubspec.yaml and ensure assets are declared:

yaml
assets:
  - assets/audio/
  - assets/images/
  - assets/data/
Issue: Images not loading
Solution: Run flutter clean then flutter pub get then rebuild

Issue: Hive initialization error
Solution: Make sure await Hive.initFlutter() is called before using any boxes

📄 License
This project is submitted for ArvyaX Flutter Developer Interview Assignment.

👨‍💻 Author
Tanim Mahmud

GitHub: TanimStu068

Email: tanim.mahmud@example.com

 Acknowledgments
Flutter team for amazing framework

Provider package for simple state management

Hive for fast local storage

Unsplash for placeholder images (replace with actual credits if used)

Built with Flutter & ❤️

Time spent: ~7 hours

text

## Also create the screenshots folder and add your images:

```bash
# Create screenshots folder in your project
mkdir screenshots

# Copy your 5 screenshots to this folder with these names:
# - home.png
# - details.png
# - player.png  
# - reflection.png
# - journal.png
Then commit and push:

bash
git add screenshots/
git add README.md
git commit -m "Add README and screenshots"
git push
