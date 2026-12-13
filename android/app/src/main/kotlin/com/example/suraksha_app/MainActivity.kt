package com.example.suraksha_app

import android.os.Build
import android.telephony.SmsManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "suraksha/sms")
            .setMethodCallHandler { call, result ->
                if (call.method == "sendSms") {
                    val to = call.argument<String>("to")
                    val message = call.argument<String>("message")
                    if (to == null || message == null) {
                        result.error("BAD_ARGS", "Missing number or message", null)
                        return@setMethodCallHandler
                    }
                    try {
                        val sms: SmsManager = if (Build.VERSION.SDK_INT >= 31) {
                            getSystemService(SmsManager::class.java)
                        } else {
                            @Suppress("DEPRECATION")
                            SmsManager.getDefault()
                        }
                        val parts = sms.divideMessage(message)
                        sms.sendMultipartTextMessage(to, null, parts, null, null)
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("SMS_FAILED", e.message, null)
                    }
                } else {
                    result.notImplemented()
                }
            }
    }
}