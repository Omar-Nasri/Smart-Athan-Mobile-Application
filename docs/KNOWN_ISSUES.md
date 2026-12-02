# Known Issues, Risks and Open Questions

This file lists technical risks, Android platform limits, and questions for the owner.

## Open questions for the owner

All questions were answered by the owner on 2026-12-02.

| ID | Question | Owner decision | Recorded in |
|---|---|---|---|
| Q1 | Native Android or cross-platform? | Flutter (Dart) for UI and app-facing logic + Kotlin for the critical engine; Pigeon; minSdk 24 subject to dependency audit | D-01, D-09, D-11 |
| Q2 | Prayer-time source? | Local Umm Al-Qura calculation. The API is for verification, not automatic replacement. | FR-C9, D-04 |
| Q3 | App name and test device? | App name **Smart Athan**. Primary test device **Redmi Note 8 Pro, Android 11 (MIUI)**. | PROJECT_OVERVIEW, TASK_TRACKER |
| Q4 | Milestone order? | Core Athan functionality first, then custom alerts. | TASK_TRACKER §2 (M1, M2) |
| Q5 | Copy audio or link to it? | **Mandatory:** copy imported audio into private app storage; never depend on the original URI. | FR-A7–A9, D-06 |
| Q6 | Do alerts depend on Athan on/off settings? | No. Custom alerts operate independently of Athan enable/disable settings. | FR-D10, D-17 |
| Q7 | Playback length and audio channel? | Full audio playback with manual stop; audio settings configurable. | FR-B8, D-16 |
| Q8 | Google Play? | Google Play publication is the goal for 1.0. | NFR-16, D-18 |

Remaining small item: no logo or colour palette yet. T1 proposes a theme (green/teal + gold) with screenshots for owner review.

## Technical risks

| ID | Risk | Impact | Mitigation |
|---|---|---|---|
| R-01 | **Exact alarm permission.** On Android 14+, `SCHEDULE_EXACT_ALARM` is denied by default for new installs, and the user can revoke it any time (Android 12+). | Without it, Athan can be several minutes late in Doze. | Onboarding step with a direct link to the setting; listen for permission-state changes and reschedule; persistent warning on Home/Settings; inexact fallback so something still plays. |
| R-02 | **`USE_EXACT_ALARM` Play policy.** It is auto-granted but Google Play allows it only for apps whose core function is an alarm clock or calendar. Play publication is the 1.0 goal (Q8). | Play rejection if used without qualifying. | Use `SCHEDULE_EXACT_ALARM` (D-08), with the permission flow and degraded mode in ARCHITECTURE §6.5. |
| R-03 | **OEM battery management** (Xiaomi/MIUI, Huawei, Oppo/Realme/Vivo, OnePlus, some Samsung "sleeping apps") may block or delay alarms, or treat swipe-from-recents as a force stop. | Missed Athan on those phones. | `setAlarmClock()` (highest priority alarm type); request battery-optimisation exemption; per-brand "allow autostart / no restrictions" guide in Settings; reschedule on every app open. Cannot be fully solved by any app. |
| R-04 | **Force stop** by the user (Settings → Force stop) cancels all alarms until the app is opened again. | No Athan until next app launch. | Android rule, cannot be bypassed. Documented in Settings help. Normal swipe-from-recents does **not** do this on stock Android. |
| R-05 | **Foreground-service limits.** Android 12+ restricts starting foreground services from the background; Android 14 needs a declared type; Android 15 forbids starting `mediaPlayback` services from `BOOT_COMPLETED`. | Playback could fail to start. | Start only from an exact-alarm broadcast (an allowed exemption), declare `mediaPlayback` + permission, boot receiver only reschedules, never plays. |
| R-06 | **Notifications denied** (Android 13+). The playback service still runs, but its Stop notification is hidden and empty-folder notices are lost. | User can't stop Athan from the lock screen. | Request in onboarding; in-app Stop button; warning in Settings. |
| R-07 | **Phone not yet unlocked after reboot** (Direct Boot). App storage is unavailable until first unlock, so alarms are restored only after unlock. | A prayer between reboot and first unlock is missed. | Accept for 1.0 and document. Optional later: device-protected storage for schedule + Fajr files. |
| R-08 | **Accuracy vs. official tables.** The Umm Al-Qura formula (Fajr 18.5°, Isha +90/+120 min) can differ by 1–2 min from the published Saudi timetable; coarse location adds < 1 min. | Small differences reported by users. | Unit tests against Aladhan `method=4`; optional per-prayer ± minutes adjustment can be added later if wanted. |
| R-09 | **Manual city in another time zone** than the phone. | Displayed and scheduled times could be confusing. | Times are computed in the city's zone, scheduled as absolute instants, and displayed with the zone shown when it differs from the device. |
| R-10 | **High latitudes** (e.g. northern Europe in summer) where Fajr/Isha twilight does not occur. | Invalid or missing times. | Use the Adhan library's high-latitude rule (middle of the night / seventh of the night) and show a note. |
| R-11 | **Parallel threads editing shared files.** | Merge conflicts, inconsistent assumptions. | Ownership rules and append-only shared files ([INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md)), interfaces fixed by T1, PM review of every PR. |
| R-12 | **No real device in the cloud.** Threads can compile and run unit/Robolectric tests, but cannot prove alarm behaviour on a locked phone. | Background bugs found late. | Planner and engine logic unit-tested; emulator tests in CI; reliability spike and device checklist run by the owner on the Redmi. |
| R-13 | **Storage use** from copied audio files. | Large libraries use space. | Show size per file; deduplicate by hash; delete removes the copy. |
| R-14 | **MIUI on the owner's Redmi.** MIUI blocks `BOOT_COMPLETED` unless *Autostart* is on, and its battery saver can kill background work. | No restore after reboot; missed Athan. | In-app MIUI guide with direct intents to Autostart and battery settings; reliability spike tested on this exact phone first. |
| R-15 | **Android 11 test phone cannot exercise newer permission paths** (exact-alarm permission 31+, notification permission 33+, FGS types 34+, boot limits 35+). | Bugs on newer phones unseen. | CI emulator tests on API 33/34/36; PM review checklist per API level. |
| R-16 | **Two languages and a channel contract** (Flutter + Kotlin). | Contract drift; bugs at the boundary. | Pigeon code generation (type-checked), contract frozen after T1, one thread owns all Kotlin, contract tests on both sides. |
| R-17 | **Plan horizon.** Native fires from a 30-day plan computed by Dart. If the app is not opened for 30 days and the background Dart refresh fails, Athan stops. | Silent stop after a month. | Plan re-sent on every app open and relevant change (primary); headless Dart refresh every 12 h (extra); in-app warning when < 7 days remain and a Kotlin notification when < 3 days remain. |
| R-18 | **API 24–25 specifics:** no notification channels, no `java.time`, older foreground-service rules. | Crashes on Android 7. | `NotificationCompat`, epoch ms in Kotlin, `ContextCompat.startForegroundService`, emulator test on API 24 in CI. |
| R-19 | **Plugin min SDK.** A Flutter plugin may require > API 24 now or after an update. | Cannot keep minSdk 24. | T1-02 audit; versions pinned; plugins only off the critical path, so a replacement is cheap. |
| R-21 | **Alert skipped during a long Athan.** With the 10-minute rule, an alert scheduled more than 10 min into a very long recording is skipped. | User misses an alert. | Logged and notified ("skipped because the Athan was playing"); window is a constant that can become a setting. |
| R-22 | **Legacy Material in dependencies.** Flutter 3.47+ moved Material to `material_ui`; some packages (go_router's default pages, flutter_localizations' generated delegates) still use the deprecated `package:flutter/material.dart`, which has separate Theme/Localizations classes. | A legacy widget would ignore our theme or miss localisations. | App code uses `material_ui` only; tabs use `pageBuilder`; localisation delegates come from `material_ui`. If a plugin shows legacy Material UI, wrap it in `MaterialUiCompatibilityBridge`. |
| R-23 | **Media3 version shared with just_audio.** `just_audio` 0.10.6 requests Media3 1.4.1; Gradle resolves it to the app's 1.8.0. | Preview playback could break on an API change. | T3-04 tests preview on device; pin Media3 to what just_audio supports if a problem appears. |
| R-24 | **Cloud sessions cannot reach `dl.google.com` by default.** | No local APK builds in the default environment. | CI builds every PR; private environment with that one host (INTEGRATION_GUIDE §4b). |
| R-20 | **Future iOS limits:** 64 pending notifications, 30-second notification sounds, no free background playback. | Full Athan not possible on iOS the same way. | Out of scope for 1.0; Dart code kept platform-neutral; documented in ARCHITECTURE §10. |

## Bugs

None known. T1 limitations: the native engine only implements the bridge (handshake, echo); scheduling calls are intentionally rejected until T4. Screenshots in `docs/screenshots/t1/` are rendered by Flutter's test renderer with the fake engine, so the diagnostics card there shows "FakeBackgroundEngine".
