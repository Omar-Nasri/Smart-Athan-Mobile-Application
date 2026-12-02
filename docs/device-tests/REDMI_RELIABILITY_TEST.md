# Redmi Note 8 Pro reliability test (T4-11)

**Status: prepared in T1, NOT run.** The test needs the native scheduling engine (T4-01…T4-06, T4-10). Until T4 is merged, only the setup in §1 and the bridge check in §2 can be done. No result below has been recorded on the device.

Device: Redmi Note 8 Pro, Android 11 (API 30), MIUI. Owner runs the test; results are written in §5 and in DEVELOPMENT_LOG.md.

## 1. One-time phone setup

Do these with the app installed (`com.smartathan.debug` for debug builds, `com.smartathan` for release):

1. Developer options as in [BUILD_AND_RUN.md §3](../BUILD_AND_RUN.md#3-prepare-the-redmi-note-8-pro).
2. **Autostart:** Settings → Apps → Manage apps → Smart Athan → **Autostart: on**. Without it MIUI blocks the boot receiver (KNOWN_ISSUES R-14).
3. **Battery saver:** same screen → Battery saver → **No restrictions**.
4. **Notifications:** same screen → Notifications → all on, including lock screen.
5. **Lock app in recents (optional, note it in results):** open recents, long-press Smart Athan → lock icon. Run the tests **without** the lock first, because users usually do not lock apps.
6. The engine does not need the internet. Run at least scenario 1 a second time with Wi-Fi and mobile data off.
7. Set the phone's time automatically (Settings → Additional settings → Date & time → Use network-provided time).

## 2. Bridge check (possible now, after T1)

Settings → Native engine shows *Connected*, *Contract version 1*, `Xiaomi Redmi Note 8 Pro, Android API 30`, and an echo time. Write the echo time in §5.

## 3. Logs to capture for each scenario

With the phone connected to the PC:

```powershell
adb logcat -c
adb logcat -v time SmartAthan:V AlarmManager:I ActivityManager:I *:S > redmi-<scenario>.log
# after the scenario:
adb shell dumpsys alarm | findstr smartathan > alarms-<scenario>.txt
```

T4 must log under the tag `SmartAthan` so the filter above works. The engine's own record is the in-app fire log (`fire_log`, outcome and `playedPositionMs`), shown on the diagnostics screen that T4 adds.

## 4. Scenarios (owner's six criteria)

T4 adds a **test-alarm** button on the diagnostics screen that schedules a real event a few minutes ahead through the normal plan → alarm → service path. Use a short test Athan file (30–60 s) imported into the folder being tested.

| # | Scenario | Steps | Pass when |
|---|---|---|---|
| 1 | App closed (swiped from recents) | Schedule a test alarm 3 min ahead → swipe Smart Athan away in recents → wait | Athan plays at the minute; fire_log `played` |
| 2 | Screen locked | Schedule 3 min ahead → press power to lock → wait | Plays with screen off; Stop button on lock screen works |
| 3 | After reboot | Schedule 5 min ahead → reboot → **unlock once** → wait | Plays at the minute; `dumpsys alarm` shows the alarm again after boot |
| 4 | Audio really plays | Any of the above | Heard by ear **and** fire_log outcome `played` with `playedPositionMs` > 0 |
| 5 | Exact-alarm denial/restore | Not available on Android 11 (no such permission). Verified on an API 31+ emulator by T4-10; on the Redmi confirm the normal path shows no warning | Redmi: no "exact alarms off" warning; emulator: revoke → warning + inexact, grant → exact again |
| 6 | MIUI guidance | Settings → Background → MIUI guide | Text matches this phone; **Autostart** and **Battery saver** buttons open the right MIUI screens |

Also try once each: Doze (leave the phone untouched, screen off, 1 hour before a real prayer) and a real prayer time with the app closed.

## 5. Results (fill in on the device)

| Date | Build (commit) | Scenario | Result | Notes / log file |
|---|---|---|---|---|
| — | — | Bridge check (§2) | not run | |
| — | — | 1 App closed | not run | |
| — | — | 2 Screen locked | not run | |
| — | — | 3 After reboot | not run | |
| — | — | 4 Audio plays | not run | |
| — | — | 5 Exact-alarm path | not run | |
| — | — | 6 MIUI guidance | not run | |
