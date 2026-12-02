package com.smartathan.engine

import android.content.Context
import android.os.Build
import androidx.core.content.pm.PackageInfoCompat

/** Device and app facts reported by [EngineApi.handshake]. */
data class DeviceInfo(
    val sdkInt: Int,
    val manufacturer: String,
    val model: String,
    val appVersionName: String,
    val appVersionCode: Long,
) {
    companion object {
        fun read(context: Context): DeviceInfo {
            val pkg = context.packageManager.getPackageInfo(context.packageName, 0)
            return DeviceInfo(
                sdkInt = Build.VERSION.SDK_INT,
                manufacturer = Build.MANUFACTURER ?: "",
                model = Build.MODEL ?: "",
                appVersionName = pkg.versionName ?: "",
                appVersionCode = PackageInfoCompat.getLongVersionCode(pkg),
            )
        }
    }
}
