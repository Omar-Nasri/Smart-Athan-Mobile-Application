package com.smartathan.engine

/**
 * Values shared with Dart through the Pigeon contract (pigeons/engine_api.dart).
 * Mirrored in lib/platform/engine_constants.dart; a contract test on each side
 * checks that both lists stay identical.
 */
object EngineConstants {
    /** Bump together with the Dart constant whenever the Pigeon contract changes. */
    const val CONTRACT_VERSION = 1

    object Kind {
        const val ATHAN = "ATHAN"
        const val ALERT = "ALERT"
        const val EMPTY_FOLDER_NOTICE = "EMPTY_FOLDER_NOTICE"
        val ALL = setOf(ATHAN, ALERT, EMPTY_FOLDER_NOTICE)
    }

    object Prayer {
        const val FAJR = "FAJR"
        const val DHUHR = "DHUHR"
        const val ASR = "ASR"
        const val MAGHRIB = "MAGHRIB"
        const val ISHA = "ISHA"
        val ALL = setOf(FAJR, DHUHR, ASR, MAGHRIB, ISHA)
    }

    object Outcome {
        const val PLAYED = "played"
        const val STOPPED_BY_USER = "stopped_by_user"
        const val EMPTY = "empty"
        const val FILE_MISSING = "file_missing"
        const val SKIPPED_LATE = "skipped_late"
        const val INTERRUPTED = "interrupted"
        const val FAILED = "failed"
        val ALL = setOf(PLAYED, STOPPED_BY_USER, EMPTY, FILE_MISSING, SKIPPED_LATE, INTERRUPTED, FAILED)
    }

    object Permission {
        const val GRANTED = "granted"
        const val DENIED = "denied"
        const val NOT_REQUIRED = "not_required"
        const val UNKNOWN = "unknown"
        val ALL = setOf(GRANTED, DENIED, NOT_REQUIRED, UNKNOWN)
    }

    object Stream {
        const val ALARM = "alarm"
        const val MEDIA = "media"
        val ALL = setOf(ALARM, MEDIA)
    }

    /** ARCHITECTURE §6.6: a queued alert that cannot start within this window is skipped. */
    const val ALERT_LATE_WINDOW_MS = 10L * 60L * 1000L

    /** ARCHITECTURE §6.3: how many upcoming events are registered in AlarmManager. */
    const val ARMED_EVENT_LIMIT = 20
}
