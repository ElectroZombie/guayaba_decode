# Guayaba Decode - Project Documentation

## Project Information

- **Name:** Guayaba Decode
- **Description:** An encoder/decoder app for Guayaba Language
- **Version:** 3.2.3
- **Author:** Eric Michel Villavicencio Reyes (ElectroZombie)
- **Github:** https://github.com/ElectroZombie
- **Publish Status:** Private package (publish_to: 'none')

## SDK Requirements

- **Dart SDK:** >=3.4.0 <4.0.0
- **Flutter SDK:** compatible with Dart version
- **Target Platform:** Mobile (Android/iOS)

## Dependencies

### Production Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter | sdk | Flutter framework |
| crypto | ^3.0.3 | Cryptographic functions |
| file_picker | ^10.3.8 | File picker functionality |
| txt_docx | ^2.0.0 | Word document (.docx, .doc) text extraction |
| provider | ^6.1.5+1 | State management |

### Development Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_test | sdk | Flutter testing |
| flutter_lints | ^3.0.0 | Linting rules |

## Project Structure

```
lib/
├── main.dart              # Application entry point
├── models/                # Data models
│   ├── data_model.dart    # DataModel: maps Unicode <-> ASCII
│   └── icon_model.dart    # IconModel: active/inactive icon state
├── structs/              # Custom data structures
│   └── cryptmap.dart      # CryptMap: generates character mapping
├── services/             # Business logic and file I/O
│   ├── guayaba_decode_package.dart  # Core encryption/decryption logic
│   └── file_picker_service.dart     # File picker operations
├── providers/            # State management
│   └── crypt_method_provider.dart   # Active method provider
├── utils/                # Utility classes
│   └── tuple.dart          # Generic Tuple class
├── views/                # Screen-level widgets
│   └── my_home_page.dart   # Main UI screen
└── widgets/              # Reusable UI components
    ├── decode_widget.dart  # Main decode/encode area
    ├── gradient.dart       # Gradient widget
    ├── overflow_bar_widget.dart  # Overflow bar with buttons
    └── popup_menu_item_list_widget.dart  # Method selector menu
```

## Encryption Algorithms

The application implements 3 encryption/decryption methods:

### Method 1 - Simple Mapping

**Encryption (`encryptMethod1`):**
1. Generates a `DataModel` using `generateMap()` which creates a random pivot and gap
2. Maps each character using `mAsciiUni` map from the data model
3. Prepends the character at the pivot position and appends the character at the gap position from charList

**Decryption (`decryptMethod1`):**
1. Extracts pivot from first character of encrypted text
2. Extracts gap from last character of encrypted text
3. Regenerates the map using `regenerateMap(pivot, gap)`
4. Maps each character back using `mUniAscii` map

### Method 2 - Position-Based Complex Mapping

**Encryption (`encryptMethod2`):**
1. Gets first character code using AsciiEncoder
2. For each character position, calculates a gap based on text segment:
   - Middle third: `text.length % 20 + 1`
   - Last third: `text.length % 50 + 1`
3. Computes encrypted character using complex formula involving:
   - First character code
   - Position-based gap
   - Character code at current position squared

**Decryption (`decryptMethod2`):**
1. Decodes first character using AsciiDecoder
2. For each position, calculates gap same as encryption
3. Decodes each character using reverse formula involving square root

### Method 3 - Simple Generation

**Encryption (`encryptMethod3`):**
1. Generates a simple `DataModel` using `generateSimpleMap()` (gap = 1, sequential pivot)
2. Maps each character using `mAsciiUni` map
3. Prepends the character at the pivot position

**Decryption (`decryptMethod3`):**
1. Extracts pivot from first character
2. Regenerates map using `regenerateMap(pivot, 1)`
3. Maps each character back using `mUniAscii` map

## CryptMap Algorithm

The `CryptMap` class generates character mapping using a Linear Congruential Generator-like approach:

1. **`generateMap()`**: 
   - Generates random pivot (0-255) and gap (must be coprime with 256)
   - Iterates through all characters, building forward (`mau`) and reverse (`mua`) maps
   - Uses pivot + gap step pattern, wrapping at 256
   - Returns `DataModel` with firstPivot and gap

2. **`generateSimpleMap()`**:
   - Similar to generateMap but uses fixed gap = 1 and incremental pivot
   - Simpler mapping suitable for method 3

3. **`regenerateMap(fP, gap)`**:
   - Regenerates map from a known pivot and gap
   - Uses same algorithm as generateMap but starts from given parameters

4. **`_areCoprimes(x, y)`**:
   - Checks if two numbers are coprime using Euclidean algorithm
   - Ensures gap and 256 are coprime for proper mapping coverage

## State Management

The `CryptMethodProvider` class uses `ChangeNotifier` to:

- Track the active encryption method (`typeEncrypt`)
- Activate/deactivate icon states for each method
- Notify listeners when the method changes
- Methods can be switched via the popup menu or programmatic calls

## File Handling

### Supported Formats

- **.txt**: Plain text files read using Dart `File.readAsString()`
- **.doc and .docx**: Word documents decoded using `txt_docx` package's `DocxDecoder`

### Operations

- **Load File**: `FilePickerService.loadFile()` - picks a file and returns its content
- **Save File**: `FilePickerService.saveFile()` - saves content to user-selected location
- **Clipboard**: `Clipboard.setData()` - copies text to system clipboard

## UI/UX

The application features:

- **Dark-themed interface** with red accent color (`Color.fromARGB(215, 89, 1, 1)`)
- **Gradient background** in the main area
- **Overflow bar** with encryption/decryption buttons, method selector, and file operations
- **Text field** that updates encrypted/decrypted state in real-time
- **Popup menu** to select encryption methods
- **Status hints** that change based on context (e.g., "TEXT ENCRYPTED", "WRITE THE TEXT")

## Building the Project

### Prerequisites

1. Install Flutter SDK: https://docs.flutter.dev/get-started/install
2. Install Android Studio / VSCode with Flutter plugins
3. Set up Android development environment

### Steps

```bash
# 1. Clone or navigate to project
cd guayaba_decode

# 2. Get dependencies
flutter pub get

# 3. Run the application
flutter run

# 4. Build for release (Android)
flutter build apk --release

# 5. Build for release (iOS)
flutter build ipa --release
```

### Configured Build Environments (from README)

- **Java:** 21.0.10+7
- **Dart SDK:** 3.10.4
- **Flutter SDK:** 3.38.5
- **Android SDK:** 36.0.0
- **VSCode:** 1.107.1
- **OS:** Linux x64 6.12.68-1-MANJARO

## Assets

| Asset | Path | Description |
|-------|------|-------------|
| Logo | `assets/images/logo.png` | Application logo |
| Characters | `assets/chars.json` | Character list for encryption algorithms |

## Roadmap / Future Enhancements

1. **Add more encryption methods** (currently 3 methods, more can be added)
2. **Support additional file formats** (pdf, html, etc.)
3. **Add preset character sets** or user-defined mappings
4. **Implement history** of encrypted/decrypted texts
5. **Add sharing options** via social media or other apps
6. **Improve error handling** for edge cases
7. **Add unit tests** for encryption/decryption algorithms
8. **Internationalization** (i18n) support
9. **Material You / dynamic theming** support
10. **Export to more formats** (pdf, html)

## Known Issues / TODOs

- Method "COMING SOON..." placeholder in popup menu (beyond methods 1-3)
- Method 2 and 3 decryption may have edge cases with certain input texts
- No history persistence across app launches
- File save dialog could provide better default filenames