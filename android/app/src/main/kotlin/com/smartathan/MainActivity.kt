package com.smartathan

import com.smartathan.engine.EngineApi
import com.smartathan.engine.EngineApiImpl
import com.smartathan.engine.EngineEvents
import com.smartathan.engine.PigeonEventSink
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

/**
 * The only Activity. It hosts the Flutter UI and registers the Pigeon
 * [EngineApi] so Dart can talk to the native engine while the app is open.
 *
 * Nothing on the alarm -> playback path depends on this Activity or on the
 * Flutter engine being alive (ARCHITECTURE §2, rule 1).
 */
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val events = PigeonEventSink(EngineEvents(messenger))
        EngineApi.setUp(messenger, EngineApiImpl.create(applicationContext, events))
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        EngineApi.setUp(flutterEngine.dartExecutor.binaryMessenger, null)
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
