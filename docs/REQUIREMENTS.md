# Requirements

Source of truth: the owner's project brief. This file restates it with IDs so tasks and reviews can reference each item. Items marked **[clarify]** are ambiguous and listed in [KNOWN_ISSUES.md](KNOWN_ISSUES.md#open-questions-for-the-owner).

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
| FR-A7 | Imported files stay playable after app close, reboot, or the original file being moved or deleted on the phone. |

### FR-B — Automatic Athan playback

| ID | Requirement |
|---|---|
| FR-B1 | At each prayer time the app identifies the prayer, reads its folder, picks one file at random, and plays it. |
| FR-B2 | Selection is independent per prayer. A folder with one file always plays that file. |
| FR-B3 | The app should avoid always playing the same file (do not repeat the previous pick when the folder has 2+ files). |
| FR-B4 | Empty folder: no Athan is played; the user gets a notification that no sound is assigned. |
| FR-B5 | Global enable/disable of automatic Athan. |
| FR-B6 | Per-prayer enable/disable of automatic Athan. |
| FR-B7 | A missing or unreadable file is skipped; another file from the folder is tried, else the user is notified. |
| FR-B8 | The user can stop a playing Athan from the notification (and from the lock screen). |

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
| FR-C9 | **[clarify]** The brief says "retrieve using an API". Proposed: compute on device with a verified library, and use the Aladhan API (method 4 = Umm Al-Qura) to cross-check. See decision D-04. |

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
| FR-D10 | Alerts fire even when automatic Athan for that prayer is disabled (they are independent). **[clarify]** |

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
| NFR-12 | **No third-party Flutter plugin on the critical path** (alarm → playback); native Android APIs only there. |
| NFR-10 | **No fake data** in the real scheduling path. |
