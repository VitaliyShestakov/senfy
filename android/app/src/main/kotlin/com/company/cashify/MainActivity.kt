package com.company.cashify

import android.app.Activity
import android.content.Intent
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private var pendingResult: MethodChannel.Result? = null
    private var pendingContent: String? = null
    private val backupRequest = 7431

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "cashify/backup")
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
