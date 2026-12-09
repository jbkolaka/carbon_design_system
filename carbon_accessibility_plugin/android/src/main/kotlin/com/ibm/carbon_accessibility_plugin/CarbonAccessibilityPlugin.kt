package com.ibm.carbon_accessibility_plugin

import android.content.Context
import android.provider.Settings
import io.flutter.embedding.engine.plugins.FlutterPlugin

class CarbonAccessibilityPlugin :
    FlutterPlugin,
    CarbonAccessibilityPluginApi {
    private lateinit var context: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        CarbonAccessibilityPluginApi.setUp(flutterPluginBinding.binaryMessenger, this)
    }

    override fun isHighContrastEnabled(): Boolean =
        Settings.Secure.getInt(context.contentResolver, "high_text_contrast_enabled", 0) == 1

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        CarbonAccessibilityPluginApi.setUp(binding.binaryMessenger, null)
    }
}
