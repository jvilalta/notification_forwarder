package com.example.notification_forwarder

import io.flutter.embedding.android.FlutterActivity

import android.app.NotificationManager
import android.content.Context
import android.os.Build
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
	private val CHANNEL = "notification_forwarder/permissions"

	override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
		super.configureFlutterEngine(flutterEngine)
		MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
			if (call.method == "isNotificationAllowed") {
				val packageName = call.argument<String>("packageName")
				if (packageName == null) {
					result.success(false)
					return@setMethodCallHandler
				}
				val allowed = isNotificationAllowed(packageName)
				result.success(allowed)
			} else {
				result.notImplemented()
			}
		}
	}

	private fun isNotificationAllowed(packageName: String): Boolean {
		val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
		return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
			val channels = notificationManager.notificationChannels
			// If any channel for the package is enabled, consider notifications allowed
			channels.any { it.name != null && it.id != null && it.importance != NotificationManager.IMPORTANCE_NONE && it.id.startsWith(packageName) }
		} else {
			// For pre-Oreo, check if notifications are enabled globally
			notificationManager.areNotificationsEnabled()
		}
	}
}
