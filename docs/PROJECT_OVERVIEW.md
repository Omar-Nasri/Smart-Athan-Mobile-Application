# Project Overview — Smart Athan

> Status: **Revision 3 approved; T1 Foundation under review (PR #3).** The app runs and the Flutter ↔ Kotlin bridge works; prayer times, audio and scheduling arrive in T2–T5.
> Owner and final decision-maker: Omar. App name: **Smart Athan**. Stack: Flutter (Dart) + Kotlin engine, minSdk 24 (Android 7.0). Primary test device: Redmi Note 8 Pro, Android 11.

## Purpose

An Android application that gives the user full control over the Athan sounds and prayer-related reminders played through the day:

- Plays an Athan automatically at each of the five daily prayers, using the **Umm Al-Qura** calculation method.
- Keeps five independent Athan folders (Fajr, Dhuhr, Asr, Maghrib, Isha). At each prayer it picks **one file at random** from that prayer's folder.
- Lets the user create **custom sound alerts** tied to a prayer ("N minutes before/after Athan"), repeating on chosen weekdays, each with its own sound.
- Works reliably when the app is in the background, removed from recents, with the screen locked, and after a reboot.

## Scope (version 1.0)

In scope:

| Area | Summary |
|---|---|
| Athan sound management | 5 folders, import MP3 via system picker (private copy), list, preview, delete, name, duration, storage usage |
| Automatic Athan | Random selection per prayer, per-prayer and global on/off, notify when folder is empty |
| Prayer times | Umm Al-Qura, GPS or manual city, today's times, next prayer and countdown, offline cache |
| Custom alerts | Name, prayer, before/after, minutes, weekdays, sound from phone storage, add/edit/delete/enable |
| Screens | Home, Athan Sounds (+ folder detail), Custom Alerts, Add/Edit Alert, Settings |
| Background | Exact alarms, foreground audio service, reboot / time-change / timezone restore |
| Localisation | Arabic and English, full RTL in Arabic, readable Arabic font |
| Persistence | drift (SQLite) in Flutter + a small native schedule store; imported audio stored in app storage |

Out of scope for 1.0 unless the owner asks otherwise: iOS (the architecture keeps it possible later), home-screen widgets, Wear OS, cloud backup/sync, Qibla compass, Hijri-date adjustments by the user, other calculation methods.

## Deliverables

1. Complete Android source code (Flutter/Dart for UI and logic, Kotlin for the native background engine) in this repository.
2. Functional UI for all required screens.
3. Working audio management, Umm Al-Qura integration, random playback, custom alerts, background scheduling, persistence.
4. Build and run instructions (`README.md`).
5. Architecture and decision documentation (`docs/`).

## Project documents

| File | Content |
|---|---|
| [REQUIREMENTS.md](REQUIREMENTS.md) | Functional and non-functional requirements, with IDs |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Stack, layers, data model, scheduling and audio design, decisions |
| [TASK_TRACKER.md](TASK_TRACKER.md) | Phases, threads, task register, dependencies, status |
| [DEVELOPMENT_LOG.md](DEVELOPMENT_LOG.md) | Dated record of decisions and milestones |
| [INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md) | Shared interfaces, ownership, branch/PR and hand-off rules |
| [KNOWN_ISSUES.md](KNOWN_ISSUES.md) | Risks, platform limits, open questions, bugs |
| [BUILD_AND_RUN.md](BUILD_AND_RUN.md) | Windows setup, running on the Redmi, tests |
| [device-tests/REDMI_RELIABILITY_TEST.md](device-tests/REDMI_RELIABILITY_TEST.md) | T4-11 device test setup and results |
