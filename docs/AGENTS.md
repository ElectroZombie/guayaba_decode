# AGENTS.md

## Project: Guayaba Decode

**Author:** Eric Michel Villavicencio Reyes (ElectroZombie)  
**Github:** https://github.com/ElectroZombie  
**Version:** 3.2.3

## Project Overview

Guayaba Decode is a mobile application (Flutter) for encrypting and decrypting text using the Guayaba Language. The application supports 3 encryption/decryption methods and provides a user-friendly interface for text transformation.

## Architecture

The project follows a clean separation of concerns:

- **models/**: Data models (`DataModel`, `IconModel`) and structure (`CryptMap`)
- **providers/**: State management (`CryptMethodProvider` using ChangeNotifier)
- **services/**: Business logic and file operations (`GuayabaDecode`, `FilePickerService`)
- **structs/**: Custom data structures (`CryptMap`)
- **utils/**: Utility classes (`Tuple`)
- **views/**: Screen-level widgets (`MyHomePage`)
- **widgets/**: Reusable UI components (`decode_widget`, `overflow_bar_widget`, etc.)

## Key Components

### Encryption Methods (3 methods supported)

1. **Method 1**: Simple character mapping using pivot and gap generation
2. **Method 2**: Complex encryption with gap calculation based on text position
3. **Method 3**: Simple mapping using `generateSimpleMap()`

### Core Classes

- **`DataModel`**: Holds the mapping between Unicode and ASCII characters (`mUniAscii`, `mAsciiUni`), plus `firstPivot` and `gap` values
- **`CryptMap`**: Generates and regenerates the character mapping maps using random pivot and gap values
- **`Tuple`**: Generic tuple class used to pair functions and icon models
- **`CryptMethodProvider`**: State provider that manages the active encryption method and associated icon state

### File Handling

- **`FilePickerService`**: Handles picking and saving files (txt, doc, docx formats)
- Assets: `assets/chars.json` contains the character list used for encryption

## Usage

### Encryption

1. Select an encryption method (1, 2, or 3) from the popup menu
2. Enter or paste the text to encrypt
3. The encrypted text appears in real-time as you type
4. Use "COPY TO CLIPBOARD" to copy the result
5. Use "SAVE FILE" to save as .txt, .docx, or .doc

### Decryption

1. Ensure the text is encrypted (flag indicates encrypted state)
2. Select the matching encryption method
3. Enter the encrypted text
4. The decrypted text appears
5. Use "COPY TO CLIPBOARD" or "SAVE FILE" to export

## Methods Map

The application maintains a static map of encryption methods:

```dart
static Map<int, Tuple<Tuple<Function, Function>, IconModel>> methodsMap = {
  1: Tuple(
      T: Tuple(
          T: GuayabaDecode.encryptMethod1, K: GuayabaDecode.decryptMethod1),
      K: IconModel(active: true)),
  2: Tuple(
      T: Tuple(
          T: GuayabaDecode.encryptMethod2, K: GuayabaDecode.decryptMethod2),
      K: IconModel(active: false)),
  3: Tuple(
      T: Tuple(
          T: GuayabaDecode.encryptMethod3, K: GuayabaDecode.decryptMethod3),
      K: IconModel(active: false)),
};
```

## Building & Running

### Prerequisites

- Flutter SDK: >=3.4.0 <4.0.0
- Dart SDK: compatible with Flutter
- Android SDK (for Android builds)
- Java 21+

### Commands

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run

# Build for Android
flutter build android

# Build for iOS
flutter build ios
```

### Build Specs (from README)

- Java Version: 21.0.10+7
- Dart SDK: 3.10.4
- Flutter SDK: 3.38.5
- Android SDK: 36.0.0
- VSCode: 1.107.1
- OS: Linux x64 6.12.68-1-MANJARO

## Assets

- `assets/chars.json`: Character list for encryption algorithms
- `assets/images/logo.png`: Application logo

## Licensing

This is a private project by ElectroZombie. See root for details.

## ElectroZombie Basics Directives

This project follows the ElectroZombie basics programming directives:

1. **Documentation** — Documentation is created in a `docs` folder and includes `AGENTS.md` with project overview, architecture, and usage information.

2. **Skill Usage** — Pertinent skills are used when the technology demands it and they are available (e.g., dart, flutter, go skills as applicable).

3. **Clarification** — Ambiguous situations or choices are clarified with the user before proceeding with implementation.

4. **Roadmap & Docs Updates** — The roadmap and all documentation are kept updated in every step of the development process.

5. **Git Commits** — Changes are committed in every logical step using the user's global git identity.

6. **Git Identity** — The user's global git identity (name and email) is used for all commits. This project uses:
   - Name: ElectroZombie
   - Email: daphniphyllum901@gmail.com