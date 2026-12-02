package com.smartathan.engine

import android.content.Context

/**
 * Kotlin side of the Pigeon [EngineApi].
 *
 * T1 status: the bridge methods ([handshake], [requestEcho]) are complete.
 * The scheduling, permission and playback methods are owned by T4 and are
 * NOT implemented yet. Until then they answer honestly:
 * - queries return the true "nothing stored / nothing armed / unknown" state;
 * - [replacePlan] REJECTS every plan (accepted = false), so Dart can never
 *   believe a schedule is armed when it is not;
 * - actions throw [EngineFlutterError] with code "unimplemented", which Dart
 *   receives as a PlatformException.
 */
class EngineApiImpl(
    private val deviceInfo: () -> DeviceInfo,
    private val events: EngineEventSink,
) : EngineApi {

    override fun handshake(dartContractVersion: Long): EngineInfo {
        val info = deviceInfo()
        return EngineInfo(
            contractVersion = EngineConstants.CONTRACT_VERSION.toLong(),
            sdkInt = info.sdkInt.toLong(),
            manufacturer = info.manufacturer,
            model = info.model,
            appVersionName = info.appVersionName,
            appVersionCode = info.appVersionCode,
        )
    }

    override fun requestEcho(token: String) {
        events.echo(token)
    }

    override fun replacePlan(plan: SchedulePlan): PlanResult = PlanResult(
        accepted = false,
        storedVersion = 0,
        eventCount = 0,
        armedCount = 0,
        nextTriggerAtMs = null,
        errors = listOf(NOT_IMPLEMENTED_REPLACE_PLAN),
    )

    override fun getStatus(): EngineStatus = EngineStatus(
        storedPlanVersion = 0,
        planGeneratedAtMs = null,
        planValidUntilMs = null,
        eventCount = 0,
        armedCount = 0,
        nextEventKey = null,
        nextTriggerAtMs = null,
        exactAlarmDegraded = false,
        lastFire = null,
    )

    override fun getPermissionStatus(): PermissionStatus {
        val info = deviceInfo()
        return PermissionStatus(
            notifications = EngineConstants.Permission.UNKNOWN,
            exactAlarm = EngineConstants.Permission.UNKNOWN,
            ignoringBatteryOptimizations = EngineConstants.Permission.UNKNOWN,
            oemAutostartSettingsAvailable = false,
            manufacturer = info.manufacturer,
            sdkInt = info.sdkInt.toLong(),
        )
    }

    override fun openExactAlarmSettings() = unimplemented("openExactAlarmSettings", "T4-06")
    override fun requestNotificationPermission() = unimplemented("requestNotificationPermission", "T4-06")
    override fun requestIgnoreBatteryOptimizations() = unimplemented("requestIgnoreBatteryOptimizations", "T4-06")
    override fun openOemAutostartSettings() = unimplemented("openOemAutostartSettings", "T4-06")

    /** Nothing can be playing before the playback service exists, so stopping is a true no-op. */
    override fun stopPlayback() = Unit

    override fun testFire(kind: String, prayer: String) = unimplemented("testFire", "T4-03")

    /** No event has ever fired before the engine exists, so the log is truly empty. */
    override fun readFireLog(sinceMs: Long): List<FireLogEntry> = emptyList()

    private fun unimplemented(method: String, task: String): Nothing =
        throw EngineFlutterError("unimplemented", "$method is not implemented yet ($task)", null)

    companion object {
        const val NOT_IMPLEMENTED_REPLACE_PLAN =
            "Native scheduling engine is not implemented yet (T4-01); plan was not stored."

        fun create(context: Context, events: EngineEventSink): EngineApiImpl {
            val appContext = context.applicationContext
            return EngineApiImpl({ DeviceInfo.read(appContext) }, events)
        }
    }
}
