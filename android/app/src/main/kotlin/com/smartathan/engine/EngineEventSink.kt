package com.smartathan.engine

import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch

/**
 * Kotlin -> Dart events. Abstracted from the generated [EngineEvents] class so
 * engine code can be unit-tested on the JVM without a Flutter engine.
 * Events are delivered only while the Flutter UI is running; the engine never
 * waits for them.
 */
interface EngineEventSink {
    fun echo(token: String)
    fun playbackStateChanged(state: PlaybackState)
    fun permissionChanged(status: PermissionStatus)
    fun eventFired(entry: FireLogEntry)
}

/**
 * Forwards to the Pigeon-generated [EngineEvents], whose methods are suspend
 * functions (Pigeon 30). Each event is sent from the main thread, as the
 * platform channel requires, without blocking the caller. Delivery errors
 * (e.g. the Flutter UI is gone) are ignored on purpose: events are
 * best-effort and nothing in the engine depends on them.
 */
class PigeonEventSink(
    private val events: EngineEvents,
    private val scope: CoroutineScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate),
) : EngineEventSink {
    private fun send(block: suspend () -> Unit) {
        scope.launch { runCatching { block() } }
    }

    override fun echo(token: String) = send { events.onEcho(token) }
    override fun playbackStateChanged(state: PlaybackState) = send { events.onPlaybackStateChanged(state) }
    override fun permissionChanged(status: PermissionStatus) = send { events.onPermissionChanged(status) }
    override fun eventFired(entry: FireLogEntry) = send { events.onEventFired(entry) }
}
