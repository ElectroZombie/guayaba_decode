# Guayaba Decode Developer Guide

Guayaba Decode 3.2.3 is a Flutter application for encoding and decoding text with the Guayaba character-mapping algorithms. The package is not configured for publication to pub.dev, but it is licensed under MIT for source-code use and redistribution under that license's terms.

**Maintainer:** Eric Michel Villavicencio Reyes (ElectroZombie) · [GitHub](https://github.com/ElectroZombie)

For product usage, see [GUIDELINES.md](GUIDELINES.md). For security limitations, see [AUDIT.md](AUDIT.md); the custom algorithms must not be presented as a replacement for reviewed cryptography.

## Requirements

- Flutter with a Dart SDK satisfying `>=3.4.0 <4.0.0`, as declared in `pubspec.yaml`.
- Platform tooling for the selected target:
  - **Linux:** Flutter's Linux desktop prerequisites, including a C/C++ toolchain, CMake, Ninja, pkg-config, and GTK development files.
  - **Android:** Android SDK and a Java version compatible with the configured Android Gradle Plugin.
- Network access for dependencies and Flutter platform artifacts that are not already cached.

The repository currently contains Android and Linux runners. Do not assume that another Flutter target is configured merely because Flutter supports it.

Use the official [Flutter installation documentation](https://docs.flutter.dev/get-started/install) and `flutter doctor` to verify the local toolchain.

## Setup

```bash
git clone https://github.com/ElectroZombie/guayaba_decode.git
cd guayaba_decode
flutter pub get
```

If the repository was obtained without Git, enter the project directory and run only `flutter pub get`.

## Run

List available devices, then select one explicitly when more than one is present:

```bash
flutter devices
flutter run -d linux
# Or, using an ID printed by flutter devices:
flutter run -d <device-id>
```

## Build

```bash
# Linux release
flutter build linux --release

# Android APK
flutter build apk --release
# For a debug APK instead:
flutter build apk --debug
```

Build outputs:

- Linux bundle: `build/linux/x64/release/bundle/`
- Android APKs: `build/app/outputs/flutter-apk/`

Flutter may need to download platform artifacts during the first build. A stalled artifact download is a network/toolchain issue, not evidence of a source-code failure. Avoid launching multiple Flutter commands while one holds the SDK startup lock.

### Android configuration and troubleshooting

The current Android configuration uses:

| Component | Configured value |
| --- | --- |
| Java source/target | 17 |
| Android Gradle Plugin | 9.1.0 |
| Kotlin Gradle Plugin | 2.2.20 |
| Gradle wrapper | 9.7.1 (`-all` distribution) |

Treat these as project-specific compatibility choices, not versions to copy blindly into another Flutter project. The release build type currently uses the debug signing configuration; **do not distribute that output as a production release** until authorized release signing is configured and verified.

- Keep the Gradle wrapper URL in `android/gradle/wrapper/gradle-wrapper.properties` consistent with the Android Gradle Plugin and Java versions used by the project.
- Keep machine-specific Flutter and Android SDK locations in `android/local.properties`; do not commit another machine's paths.
- Gradle and plugin artifacts may be reused from the local Gradle cache, but uncached dependencies still require network access.
- If a moved checkout produces stale build-cache paths, remove generated build state with `flutter clean`, then run `flutter pub get` and rebuild.
- Treat Gradle, AGP, Kotlin, and JDK upgrades as one compatibility-checked change rather than copying versions from another project.

## Verify

```bash
# Static analysis
flutter analyze

# Unit/widget tests
flutter test

# Tests with coverage
flutter test --coverage

# Check formatting without changing files
dart format --output=none --set-exit-if-changed .
```

The test inventory and current verification limits are recorded in [AUDIT.md](AUDIT.md). Contribution review requirements are in [CONTRIBUTING.md](CONTRIBUTING.md).

## Dependencies

Direct dependencies and constraints are owned by `pubspec.yaml`; resolved versions are owned by `pubspec.lock`. The application uses Flutter, Provider, File Picker, `txt_docx`, and `crypto`, with Flutter Test and Flutter Lints for development. Update this overview when adding or removing a dependency, but do not duplicate version tables here.

## Documentation map

| Document | Use it for |
| --- | --- |
| [GUIDELINES.md](GUIDELINES.md) | Installation, usage, features, FAQ, troubleshooting, and support for end users |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Source layout, platform integration, algorithms, state, and data flow |
| [STYLES.md](STYLES.md) | Visual tokens, widget styling, and accessibility |
| [TODO.md](TODO.md) | Completed milestones and prioritized future work |
| [MISSING_ELEMENTS.md](MISSING_ELEMENTS.md) | Detailed gaps and acceptance criteria |
| [AUDIT.md](AUDIT.md) | Security, network, injection, testing, and documentation audit findings |
| [DB_DESIGN.md](DB_DESIGN.md) | Current absence of a database and future schema requirements |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Development workflow, conventions, reviews, and contributor obligations |
| [AGENTS.md](AGENTS.md) | Instructions for AI coding agents |

`API.md` is intentionally absent because the application does not expose a supported public programmatic API. `SAAS.md` is intentionally absent because no external SaaS provider is integrated.

## Licensing and distribution

This project is licensed under the MIT License. See the [LICENSE](../LICENSE) file for the complete license text.

`pubspec.yaml` sets `publish_to: 'none'`, which prevents accidental pub.dev publication. That setting does not change the license terms.

Flutter and third-party packages remain under their own licenses. Before distributing an application bundle:

1. Review the licenses of every direct and transitive dependency using `pubspec.yaml`, `pubspec.lock`, and the packages' license files.
2. Include all required copyright notices, license texts, and attributions in the distributed product.
3. Do not remove upstream notices or represent third-party code as project-original work.

Contributor-specific obligations are described in [CONTRIBUTING.md](CONTRIBUTING.md#licensing-and-attribution).
