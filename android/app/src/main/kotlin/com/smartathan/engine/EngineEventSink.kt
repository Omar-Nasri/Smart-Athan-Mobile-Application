package com.smartathan.engine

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

/** Forwards to the Pigeon-generated [EngineEvents]; delivery errors are ignored on purpose. */
class PigeonEventSink(private val events: EngineEvents) : EngineEventSink {
    override fun echo(token: String) = events.onEcho(token) { }
    override fun playbackStateChanged(state: PlaybackState) = events.onPlaybackStateChanged(state) { }
    override fun permissionChanged(status: PermissionStatus) = events.onPermissionChanged(status) { }
    override fun eventFired(entry: FireLogEntry) = events.onEventFired(entry) { }
}
