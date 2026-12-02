# Requirements

Source of truth: the owner's project brief plus the owner's decisions of 2026-12-02 (see [KNOWN_ISSUES.md](KNOWN_ISSUES.md#open-questions-for-the-owner)). This file restates them with IDs so tasks and reviews can reference each item. No items are open.

## 1. Functional requirements

### FR-A — Athan sound management

| ID | Requirement |
|---|---|
| FR-A1 | The app creates and manages five folders: Fajr, Dhuhr, Asr, Maghrib, Isha. |
| FR-A2 | The user can add multiple MP3 files to any folder via the system file picker (multi-select). |
| FR-A3 | The user can view all files in each folder (name and, where available, duration). |
| FR-A4 | The user can delete a file from a folder. |
| FR-A5 | The user can preview any file (play / stop). |
| FR-A6 | Each folder is managed independently. |
| FR-A7 | **Mandatory:** importing copies the actual audio file into the app's private internal storage. The app manages its own copy and never stores only a reference, URI or link to the original. The Athan keeps working if the user moves, renames or deletes the original. |
| FR-A8 | The user can see how much storage the recordings use: per file, per folder, and in total. |
| FR-A9 | Deleting a recording removes the app's private copy and frees the space. |

### FR-B — Automatic Athan playback

| ID | Requirement |
|---|---|
| FR-B1 | At each prayer time the app identifies the prayer, reads its folder, picks one file at random, and plays it. |
| FR-B2 | Selection is independent per prayer. A folder with one file always plays that file. |
| FR-B3 | The random file is chosen **by the Kotlin engine at playback time**. The same recording is never played twice in a row for a prayer when 2 or more files are available. |
| FR-B4 | Empty folder: no Athan is played; the user gets a notification that no sound is assigned. |
| FR-B5 | Global enable/disable of automatic Athan. |
| FR-B6 | Per-prayer enable/disable of automatic Athan. |
| FR-B7 | A missing or unreadable file is skipped; another file from the folder is tried, else the user is notified. |
| FR-B8 | The full recording plays by default. The user can stop it manually from the notification, the lock screen, or the app. Audio settings (stream, volume, fade-in, vibration, optional maximum length) are configurable. |
| FR-B9 | **Conflicts:** Athan has priority over custom alerts. An alert never interrupts an ongoing Athan; it is queued and plays after the Athan, or is skipped (and logged, with a notification) if it cannot start within 10 minutes of its scheduled time. An Athan stops a playing alert. Details: ARCHITECTURE §6.6. |

### FR-C — Prayer times (Umm Al-Qura)

| ID | Requirement |
|---|---|
| FR-C1 | Times are computed with the **Umm Al-Qura** method (Fajr 18.5°, Isha = Maghrib + 90 min, + 30 min in Ramadan). |
| FR-C2 | Location from the device with permission (coarse is enough). |
| FR-C3 | Manual location: pick a city from a list or search, or enter coordinates. |
| FR-C4 | Show today's five times, the next prayer, and a live countdown. |
| FR-C5 | Times update automatically on a new day, location change, time change, or timezone change. |
| FR-C6 | API/network failures are handled gracefully with clear messages. |
| FR-C7 | Latest times are cached so scheduling continues offline. |
| FR-C8 | Show Hijri and Gregorian date. |
| FR-C9 | Times are calculated **locally** with the Umm Al-Qura method. The Aladhan API (method 4 = Umm Al-Qura) is used **for verification only**, never as an automatic replacement (owner decision, Q2). |

### FR-D — Custom sound alerts

| ID | Requirement |
|---|---|
| FR-D1 | Each alert has a name (required, non-blank). |
| FR-D2 | Each alert is tied to one prayer. |
| FR-D3 | Offset is "before" or "after" Athan, with a number of minutes (proposed range 0–180). |
| FR-D4 | Repeat days: any subset of Sat–Fri, at least one; "all days" shortcut. Week starts on Saturday in the picker. |
| FR-D5 | Plays only on selected days. The weekday is that of the **trigger moment** (e.g. "Fajr − 30 min" on Friday fires on Friday). |
| FR-D6 | Sound chosen from phone storage (MP3), previewable, file name shown, changeable later, reusable across alerts. |
| FR-D7 | Alert sounds are independent of the five Athan folders. |
| FR-D8 | List, add, edit, delete, enable/disable alerts. |
| FR-D9 | Each list row shows name, prayer, timing, days, enabled toggle. |
| FR-D10 | Custom alerts operate independently of the Athan enable/disable settings (global and per prayer) (owner decision, Q6). |

### FR-E — Screens

| ID | Screen | Must show / do |
|---|---|---|
| FR-E1 | Home | Hijri + Gregorian date, location, five times, prominent next prayer + countdown, Athan status, shortcuts to Athan sounds and alerts |
| FR-E2 | Athan Sounds | Five folder cards: name, file count, open, add sound |
| FR-E3 | Folder detail | File list, preview, delete, add |
| FR-E4 | Custom Alerts | List with toggle, prominent Add button |
| FR-E5 | Add/Edit Alert | All fields, validation, Save / Cancel |
| FR-E6 | Settings | Global + per-prayer Athan, location, method (Umm Al-Qura, shown), audio settings, notification/alarm permissions, background/battery settings, language |

## 2. Non-functional requirements

| ID | Requirement |
|---|---|
| NFR-1 | **Reliability:** scheduled events fire within ±1 minute when app is backgrounded, removed from recents, screen locked, device in Doze, and after reboot. |
| NFR-2 | **No duplicates:** at most one alarm per event; rescheduling replaces, never adds. |
| NFR-3 | **Persistence:** all data survives app restart, update, and reboot. |
| NFR-4 | **Compatibility:** Android 7.0 (API 24) to Android 16 (API 36). Android 6.0 and older are not supported. Must be tested on Android 11 (owner's Redmi Note 8 Pro, MIUI) and on emulators for API 24, 30, 33, 34 and 36. Correct handling of API 31+ exact alarms, API 33+ notifications, API 34+ foreground-service types, API 35+ boot restrictions. |
| NFR-5 | **Localisation:** Arabic and English, full RTL mirroring, Arabic-Indic digits optional. |
| NFR-6 | **UX quality:** Material 3, consistent design system, Islamic-inspired but restrained, light/dark themes, smooth transitions, accessible touch targets and contrast. |
| NFR-7 | **Battery:** no polling or long-running services; the app is idle between alarms. |
| NFR-8 | **Privacy:** location stays on the device; no analytics; network used only for the optional cross-check and city search. |
| NFR-9 | **Maintainability:** clean architecture, unit tests for time calculation, alert offset logic, random selection and scheduler planning. |
| NFR-11 | **Portability:** Flutter UI and logic kept platform-neutral so iOS can be added later; Android reliability takes priority. |
| NFR-12 | **No third-party Flutter plugin on the critical path** (alarm → playback); native Android APIs only there. The Kotlin engine never depends on Flutter being alive when an alarm fires. |
| NFR-13 | **Transactional schedule updates:** Kotlin validates and persists the complete new schedule before acknowledging success; on failure the previous valid schedule is kept. |
| NFR-14 | **Schedule freshness:** the schedule is refreshed on app open and whenever relevant settings or location change; a 12-hour background refresh is an extra safety net; the user is warned before the stored schedule expires. |
| NFR-15 | **Reboot recovery** works entirely from Kotlin's persisted data. |
| NFR-16 | **Play Store readiness:** 1.0 targets Google Play publication (compliant permissions, privacy policy, signed release bundle). |
| NFR-10 | **No fake data** in the real scheduling path. |
