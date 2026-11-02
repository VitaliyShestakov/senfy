package com.company.senfy

import android.app.Activity
import android.content.Intent
import android.content.res.AssetManager
import android.content.res.Configuration
import android.content.res.Resources
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private var pendingResult: MethodChannel.Result? = null
    private var pendingContent: String? = null
    private val backupRequest = 7431
    private var appearance = NativeAppTheme.SYSTEM
    private var appearanceResources: Resources? = null

    override fun getResources(): Resources {
        return appearanceResources ?: super.getResources()
    }

    override fun getAssets(): AssetManager {
        return appearanceResources?.assets ?: super.getAssets()
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        val configuration = Configuration(newConfig)
        val nightMode = when (appearance) {
            NativeAppTheme.SYSTEM -> newConfig.uiMode and Configuration.UI_MODE_NIGHT_MASK
            NativeAppTheme.LIGHT -> Configuration.UI_MODE_NIGHT_NO
            NativeAppTheme.DARK -> Configuration.UI_MODE_NIGHT_YES
        }
        configuration.uiMode =
            (configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK.inv()) or nightMode
        // Scope the override to this activity; keep the system configuration
        // intact so selecting System can restore the device's actual mode.
        appearanceResources = if (appearance == NativeAppTheme.SYSTEM) {
            null
        } else {
            createConfigurationContext(configuration).resources
        }
        super.onConfigurationChanged(configuration)
        window.decorView.dispatchConfigurationChanged(configuration)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "senfy/appearance")
            .setMethodCallHandler { call, result ->
                if (call.method != "setTheme") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val code = call.arguments as? String
                val requested = NativeAppTheme.entries.firstOrNull { it.code == code }
                if (requested == null) {
                    result.error("invalid_theme", "Invalid app theme", null)
                    return@setMethodCallHandler
                }
                if (appearance != requested) {
                    appearance = requested
                    onConfigurationChanged(Configuration(super.getResources().configuration))
                }
                result.success(null)
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "senfy/backup")
            .setMethodCallHandler { call, result ->
                if (call.method != "save") {
                    result.notImplemented()
                } else if (pendingResult != null) {
                    result.error("busy", "A backup is already being saved", null)
                } else {
                    pendingContent = call.argument<String>("content")
                    pendingResult = result
                    val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                        addCategory(Intent.CATEGORY_OPENABLE)
                        type = "application/json"
                        putExtra(Intent.EXTRA_TITLE, call.argument<String>("filename"))
                    }
                    try {
                        startActivityForResult(intent, backupRequest)
                    } catch (error: Exception) {
                        pendingResult = null
                        pendingContent = null
                        result.error("save_failed", error.message, null)
                    }
                }
            }
    }

    @Deprecated("Used for the document creation result")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != backupRequest) return
        val result = pendingResult ?: return
        val content = pendingContent
        pendingResult = null
        pendingContent = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null || content == null) {
            result.success(false)
            return
        }
        Thread {
            try {
                val stream = contentResolver.openOutputStream(uri, "wt")
                    ?: throw IllegalStateException("Could not open backup destination")
                stream.use { it.write(content.toByteArray(Charsets.UTF_8)); it.flush() }
                runOnUiThread { result.success(true) }
            } catch (error: Exception) {
                runOnUiThread { result.error("save_failed", error.message, null) }
            }
        }.start()
    }
}

private enum class NativeAppTheme(val code: String) {
    SYSTEM("system"),
    LIGHT("light"),
    DARK("dark")
}
