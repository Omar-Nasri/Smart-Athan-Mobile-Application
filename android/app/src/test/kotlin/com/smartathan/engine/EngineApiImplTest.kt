package com.smartathan.engine

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Assert.fail
import org.junit.Test
import java.io.File

class EngineApiImplTest {

    private class RecordingSink : EngineEventSink {
        val echoes = mutableListOf<String>()
        override fun echo(token: String) { echoes += token }
        override fun playbackStateChanged(state: PlaybackState) = Unit
        override fun permissionChanged(status: PermissionStatus) = Unit
        override fun eventFired(entry: FireLogEntry) = Unit
    }

    private val device = DeviceInfo(
        sdkInt = 30,
        manufacturer = "Xiaomi",
        model = "Redmi Note 8 Pro",
        appVersionName = "1.0.0",
        appVersionCode = 1,
    )
    private val sink = RecordingSink()
    private val api = EngineApiImpl({ device }, sink)

    @Test
    fun handshakeReportsContractVersionAndDevice() {
        val info = api.handshake(EngineConstants.CONTRACT_VERSION.toLong())
        assertEquals(EngineConstants.CONTRACT_VERSION.toLong(), info.contractVersion)
        assertEquals(30L, info.sdkInt)
        assertEquals("Xiaomi", info.manufacturer)
        assertEquals("Redmi Note 8 Pro", info.model)
        assertEquals("1.0.0", info.appVersionName)
        assertEquals(1L, info.appVersionCode)
    }

    @Test
    fun requestEchoCallsBackToDartWithSameToken() {
        api.requestEcho("abc-123")
        assertEquals(listOf("abc-123"), sink.echoes)
    }

    @Test
    fun replacePlanIsRejectedUntilEngineExists() {
        val plan = SchedulePlan(
            version = 1,
            generatedAtMs = 0,
            validUntilMs = 1,
            audio = AudioSettings(EngineConstants.Stream.ALARM, 1.0, 0, false, null),
            events = emptyList(),
        )
        val result = api.replacePlan(plan)
        assertFalse(result.accepted)
        assertEquals(0L, result.storedVersion)
        assertEquals(0L, result.armedCount)
        assertTrue(result.errors.isNotEmpty())
    }

    @Test
    fun statusReportsNothingStoredOrArmed() {
        val status = api.getStatus()
        assertEquals(0L, status.storedPlanVersion)
        assertEquals(0L, status.armedCount)
        assertNull(status.nextTriggerAtMs)
        assertTrue(api.readFireLog(0).isEmpty())
    }

    @Test
    fun permissionsAreUnknownNotFakedGranted() {
        val p = api.getPermissionStatus()
        assertEquals(EngineConstants.Permission.UNKNOWN, p.notifications)
        assertEquals(EngineConstants.Permission.UNKNOWN, p.exactAlarm)
        assertEquals(EngineConstants.Permission.UNKNOWN, p.ignoringBatteryOptimizations)
        assertEquals(30L, p.sdkInt)
    }

    @Test
    fun unimplementedActionsThrowFlutterError() {
        try {
            api.testFire(EngineConstants.Kind.ATHAN, EngineConstants.Prayer.FAJR)
            fail("expected EngineFlutterError")
        } catch (e: EngineFlutterError) {
            assertEquals("unimplemented", e.code)
        }
    }

    /** Keeps EngineConstants.kt identical to pigeons/engine_constants.json (Dart checks the same file). */
    @Test
    fun constantsMatchSharedContractFile() {
        val file = File("../../pigeons/engine_constants.json")
        assertTrue("missing ${file.absolutePath}", file.exists())
        // org.json is stubbed in plain JVM unit tests, so parse with a tiny regex instead.
        val text = file.readText()
        fun list(name: String): Set<String> {
            val body = Regex("\"$name\"\\s*:\\s*\\[(.*?)]", RegexOption.DOT_MATCHES_ALL)
                .find(text)!!.groupValues[1]
            return Regex("\"([^\"]+)\"").findAll(body).map { it.groupValues[1] }.toSet()
        }
        val version = Regex("\"contractVersion\"\\s*:\\s*(\\d+)").find(text)!!.groupValues[1].toInt()
        assertEquals(EngineConstants.CONTRACT_VERSION, version)
        assertEquals(EngineConstants.Kind.ALL, list("kinds"))
        assertEquals(EngineConstants.Prayer.ALL, list("prayers"))
        assertEquals(EngineConstants.Outcome.ALL, list("outcomes"))
        assertEquals(EngineConstants.Permission.ALL, list("permissionStates"))
        assertEquals(EngineConstants.Stream.ALL, list("streams"))
    }
}
