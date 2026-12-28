package com.cricketai.pro.cricket_ai_pro

import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        try {
            if (!flutterEngine.plugins.has(HighFpsCameraPlugin::class.java)) {
                flutterEngine.plugins.add(HighFpsCameraPlugin())
            }
        } catch (t: Throwable) {
            Log.e("CricketAIPro", "Safe skip registering HighFpsCameraPlugin", t)
        }
    }
}
