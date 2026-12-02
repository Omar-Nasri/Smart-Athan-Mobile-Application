# Known Issues, Risks and Open Questions

No code exists yet, so there are no bugs. This file lists technical risks, Android platform limits, and questions for the owner.

## Open questions for the owner

| ID | Question | Proposed answer |
|---|---|---|
| Q1 | ~~Native Android or cross-platform?~~ **Answered 2026-12-02:** Flutter + Kotlin, minSdk 24, test device Redmi Note 8 Pro on Android 11. | Done |
| Q2 | Prayer times: compute on the device (works offline, no rate limits) with Aladhan `method=4` as an online cross-check, or fetch from the Aladhan API as the main source? | Compute on device, cross-check with Aladhan. Both use the same Umm Al-Qura parameters. |
| Q3 | What do you already have? Athan MP3s, logo/app name, colours or mockups? (Test phone answered: Redmi Note 8 Pro, Android 11.) Do you have Flutter and Android Studio installed, or should the README cover setup from zero? | Cloud threads can build and unit-test, but background behaviour must be tested on your phone. |
| Q4 | First milestone: everything in the brief at once, or the core loop first (prayer times + Athan folders + random background playback), then custom alerts and Arabic/RTL polish? | All features are already planned in parallel threads; nothing is dropped either way. Core loop first only changes the merge order. |
| Q5 | Imported audio: keep a private copy inside the app (survives the original being moved/deleted), or only store a link (URI) to the original file (uses no extra space but breaks if the file moves)? | Private copy (D-06). The user still picks the file from the phone's storage. |
| Q6 | Should a custom alert still play when automatic Athan for its prayer is turned off? | Yes: alerts are independent. |
| Q7 | Default audio channel: alarm volume (plays even when media is muted, respects "alarms" in Do Not Disturb) or media volume? Play the full Athan, or allow a maximum length? | Alarm channel, full length, with both configurable in Settings. |
| Q8 | Is publishing on Google Play a goal for 1.0? (Affects permission choices, privacy policy and release signing.) | Yes, design for Play compliance from the start. |

## Technical risks

| ID | Risk | Impact | Mitigation |
|---|---|---|---|
| R-01 | **Exact alarm permission.** On Android 14+, `SCHEDULE_EXACT_ALARM` is denied by default for new installs, and the user can revoke it any time (Android 12+). | Without it, Athan can be several minutes late in Doze. | Onboarding step with a direct link to the setting; listen for permission-state changes and reschedule; persistent warning on Home/Settings; inexact fallback so something still plays. |
| R-02 | **`USE_EXACT_ALARM` Play policy.** It is auto-granted but Google Play allows it only for apps whose core function is an alarm clock or calendar. | Play rejection if used without qualifying. | Use `SCHEDULE_EXACT_ALARM` (D-08). Revisit only if the owner wants to argue the alarm-clock category with Google. |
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
| R-17 | **Plan horizon.** Native fires from a 30-day plan computed by Dart. If the app is not opened for 30 days and the background Dart refresh fails, Athan stops. | Silent stop after a month. | Headless Dart refresh every 12 h via WorkManager; notification when < 5 days remain; plan re-sent on every app open. |
| R-18 | **API 24–25 specifics:** no notification channels, no `java.time`, older foreground-service rules. | Crashes on Android 7. | `NotificationCompat`, epoch ms in Kotlin, `ContextCompat.startForegroundService`, emulator test on API 24 in CI. |
| R-19 | **Plugin min SDK.** A Flutter plugin may require > API 24 now or after an update. | Cannot keep minSdk 24. | T1-02 audit; versions pinned; plugins only off the critical path, so a replacement is cheap. |
| R-20 | **Future iOS limits:** 64 pending notifications, 30-second notification sounds, no free background playback. | Full Athan not possible on iOS the same way. | Out of scope for 1.0; Dart code kept platform-neutral; documented in ARCHITECTURE §10. |

## Bugs

None yet.
