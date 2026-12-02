# Known Issues, Risks and Open Questions

No code exists yet, so there are no bugs. This file lists technical risks, Android platform limits, and questions for the owner.

## Open questions for the owner

| ID | Question | Proposed answer |
|---|---|---|
| Q1 | Native Android (Kotlin + Compose), or a cross-platform framework (Flutter / React Native) because iOS is planned later? | Native Android. Background alarms and audio are the core of this app, and native gives the most reliable control. |
| Q2 | Prayer times: compute on the device (works offline, no rate limits) with Aladhan `method=4` as an online cross-check, or fetch from the Aladhan API as the main source? | Compute on device, cross-check with Aladhan. Both use the same Umm Al-Qura parameters. |
| Q3 | What do you already have? Athan MP3s, logo/app name, colours or mockups? An Android phone (and which Android version / brand) for testing? Android Studio installed? | Cloud threads can build and unit-test, but background behaviour must be tested on your phone. |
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
| R-12 | **No real device in the cloud.** Threads can compile and run unit/Robolectric tests, but cannot prove alarm behaviour on a locked phone. | Background bugs found late. | Scheduling logic kept pure and unit-tested; device test checklist (PM-04) run by the owner on their phone, ideally on two Android versions. |
| R-13 | **Storage use** from copied audio files. | Large libraries use space. | Show size per file; deduplicate by hash; delete removes the copy. |

## Bugs

None yet.
