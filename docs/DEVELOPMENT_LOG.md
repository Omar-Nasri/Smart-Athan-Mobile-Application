# Development Log

Newest entries first. Each entry: date, thread, what changed, and whether it is implemented, tested, or verified on a device.

## 2026-12-02 — PM thread (revision 3)

- Owner approved the Flutter + Kotlin direction with conditions and answered Q2–Q8.
- ARCHITECTURE: transactional `replacePlan` (validate → persist → arm → acknowledge, previous plan kept on failure); refresh on app open and relevant changes as the primary mechanism; expiry warnings at 7 and 3 days; exact-alarm denial/restore handling; mandatory private audio copies and storage usage; random pick in Kotlin at playback time; new §6.6 Athan/alert conflict rule (alert queued, skipped if > 10 min late, Athan interrupts alert); decisions D-14 to D-18; owner-confirmed decisions marked Approved.
- REQUIREMENTS: FR-A7 to A9, FR-B3, FR-B8, FR-B9, FR-C9, FR-D10, NFR-13 to NFR-16.
- TASK_TRACKER: milestones M1 core Athan then M2 custom alerts; new tasks T3-06 (storage), T4-09 (conflict queue), T4-10 (exact-alarm degraded mode, expiry notice), T4-11 (Redmi reliability test with the owner's six criteria).
- KNOWN_ISSUES: all questions answered; R-17 and R-02 updated; R-21 added.
- Status: **revision 3 ready for final approval.** No application code written.

## 2026-12-02 — PM thread (revision 2)

- Owner changed the stack to **Flutter (Dart) + Kotlin** with `minSdk 24`; test device Redmi Note 8 Pro, Android 11 (MIUI).
- Rewrote ARCHITECTURE.md: comparison with rev 1, Flutter/Kotlin split, Pigeon contract, 30-day plan handed to native, Kotlin-only fire path, API 24 feasibility, iOS path.
- Rewrote TASK_TRACKER.md: all Kotlin work moved into T4 (native engine); planner and settings moved to T5; T3 Dart-only; reliability spike on the Redmi added right after T1.
- Updated REQUIREMENTS (NFR-4, NFR-11, NFR-12), INTEGRATION_GUIDE (Dart interfaces, contract rules), KNOWN_ISSUES (Q1 answered, R-14 to R-20), PROJECT_OVERVIEW.
- Status: **revision 2 proposed, awaiting owner approval.** No application code written.

## 2026-12-02 — PM thread

- Reviewed the project brief and the project-manager brief.
- Wrote the central documents: PROJECT_OVERVIEW, REQUIREMENTS, ARCHITECTURE, TASK_TRACKER, INTEGRATION_GUIDE, KNOWN_ISSUES, DEVELOPMENT_LOG.
- Proposed: native Android (Kotlin, Compose), single module with feature packages, Room + DataStore, Umm Al-Qura computed on device with Aladhan `method=4` cross-check, `setAlarmClock()` exact alarms with an idempotent diff scheduler, Media3 playback in a `mediaPlayback` foreground service.
- Proposed 5 development threads (T1 foundation, then T2 prayer times, T3 audio, T4 scheduling, T5 custom alerts in parallel) plus integration and QA in the PM thread.
- Status: **proposal, awaiting owner approval.** No application code written.
