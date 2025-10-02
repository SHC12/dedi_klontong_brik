# Dedi Klontong Brik

## Overview

A Flutter app built with **Clean Architecture** + **SOLID**, **KISS (Keep It Stupid Simple**.
Backend uses **crudcrud.com**

- **Flutter Version:** 3.32.6
- **Dart SDK:** 3.8.1
- **UI Reference:** https://www.behance.net/gallery/234681415/Restaurant-Admin-App-Dark-Mode-UI-Case-Study
- **State Management:** Cubit
- **APK:** https://drive.google.com/file/d/1ZiFS4vDm70KSQe2X3D6-VSjzKT8R2kqL/view?usp=sharing

## Requirements

- Flutter **3.32.6** (recommended to use FVM for version pinning)
- Dart **3.8.1**

## Quick Start

```bash
# If you use FVM
fvm use 3.32.6
fvm flutter --version

# Install dependencies
fvm flutter pub get

# Generate Build Runners
fvm dart run build_runner build --delete-conflicting-outputs

# Run on a device/emulator
fvm flutter run
```

If you are not using FVM, replace `fvm flutter` with `flutter`.

## Environment Variable

```bash
# rename .env.example to .env
cp .env.example .env

# base_url variable
BASE_URL = 'base_url'

# token api
TOKEN = 'crudcrud_token'

# sentry dsn for error reporting
SENTRY_DSN = 'sentry_dsn'

```

## Project Highlights

- **Architecture:** Presentation (Cubit) + Domain (Repositories, Entities) + Data (Repositories, Data Sources, Models)
- **State Management:** `cubit` for reactive UI states; `equatable` for value equality
- **Local Storage:** Hive for cache-first
- **DI:** `get_it` for lightweight dependency injection
- **Error Reporting:** `Sentry` for crash/error capture

## Running Unit Tests

The project includes unit and BLoC tests for core flows (Movies, TV, Explore, Search, Detail, Onboarding).

```bash
# With FVM
fvm flutter test

# Without FVM
flutter test
```

## Notes

- The UI visuals are adapted from the Behance reference; actual components, spacing, and interactions may differ to match app architecture and platform constraints.
- Ensure emulator/runtime has network access if you connect to real APIs; otherwise use mocks for tests.

---
