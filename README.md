# Journal ✦

A beautiful, cross-platform personal journal app built with Flutter. Capture your thoughts, memories, and moods — wherever you are.

> *Made with Love by Aless.*

---

## ✨ Features

- **📝 Rich Journal Entries** — Write entries with a title, freeform content, mood tag, and optional image attachment.
- **😊 Mood Tracking** — Tag each entry with an emoji mood (😃 😊 😐 😔 😢 😡 🤔).
- **🖼️ Image Attachments** — Pick an image from your gallery and attach it to any entry.
- **🗂️ Two Home Screen Layouts**
  - **Metro List** — A Windows Phone 8-inspired typographic layout. Entries grouped by date with a large, ultra-thin date header, article preview, and time below.
  - **Masonry Grid** — Pinterest-style staggered card grid, also grouped by date.
- **🎨 Theme Customisation** — Switch between Light, Dark, and System modes. Choose from 8 accent colours (violet, teal, blue, etc.).
- **💾 Local Persistence** — All data stored on-device using SQLite (via `sqflite`). No cloud, no account needed.
- **📱 Cross-Platform** — Runs on Android, iOS, Linux, macOS, Windows, and Web.

---

## 📸 Layouts

| Metro List | Masonry Grid |
|---|---|
| WP8-inspired, date-first typography | Staggered card grid grouped by day |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.11.0`
- Dart SDK (included with Flutter)

### Run locally

```bash
git clone https://github.com/your-username/journal-flutter.git
cd journal-flutter

flutter pub get
flutter run
```

> For Linux desktop, ensure `clang` is installed (`clang-20` or equivalent).

### Build for production

```bash
# Android
flutter build apk

# iOS
flutter build ipa

# Linux
flutter build linux

# Web
flutter build web
```

---

## 🏗️ Architecture

```
lib/
├── main.dart                    # App entry point, Provider setup
├── models/
│   └── journal_entry.dart       # JournalEntry data model
├── services/
│   └── database_helper.dart     # SQLite CRUD operations
├── providers/
│   ├── journal_provider.dart    # Journal state management
│   └── theme_provider.dart      # Theme & layout preferences
├── screens/
│   ├── home_screen.dart         # Metro + Grid home views
│   ├── entry_editor_screen.dart # Create / Edit entries
│   └── settings_screen.dart     # Theme & layout settings
└── theme/
    └── app_theme.dart           # Material 3 theme definitions
```

**State Management:** Provider + ChangeNotifier  
**Local Storage:** SQLite via `sqflite` / `sqflite_common_ffi` (desktop)  
**Preferences:** `shared_preferences` for theme/layout settings

---

## 📦 Key Dependencies

| Package | Purpose |
|---|---|
| `sqflite` + `sqflite_common_ffi` | Local database (mobile + desktop) |
| `provider` | State management |
| `google_fonts` | Typography |
| `image_picker` | Gallery image picking |
| `flutter_staggered_grid_view` | Masonry grid layout |
| `shared_preferences` | Persisting user preferences |
| `intl` | Date formatting |
| `uuid` | Unique entry IDs |

---

## 📋 App Package

- **Android / iOS:** `com.ams.journal`

---

## 📄 License

MIT License. Feel free to fork and customise.
