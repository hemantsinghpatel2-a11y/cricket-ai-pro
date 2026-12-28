# Flutter Wrapper & Generated Plugin Rules
-keep class io.flutter.** { *; }
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }

# Native CricketAI Pro High-FPS Camera Plugin & Activity
-keep class com.cricketai.pro.cricket_ai_pro.** { *; }

# Google ML Kit Pose Detection, MediaPipe & Vision Commons
-keep class com.google.mlkit.** { *; }
-keep class com.google_mlkit_pose_detection.** { *; }
-keep class com.google_mlkit_commons.** { *; }
-keep class com.google.mediapipe.** { *; }
-keep class com.google.android.gms.** { *; }
-keep class com.google.firebase.components.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.mediapipe.**
-dontwarn com.google.android.odml.**
-dontwarn com.google.android.gms.**
-keepattributes Signature, *Annotation*, EnclosingMethod, InnerClasses

# TensorFlow Lite (tflite_flutter)
-keep class org.tensorflow.lite.** { *; }
-keepclassmembers class org.tensorflow.lite.** { *; }
-keep class org.tensorflow.lite.nnapi.** { *; }
-keep class org.tensorflow.lite.gpu.** { *; }
-dontwarn org.tensorflow.lite.**

# BLE Wearables (flutter_blue_plus - both legacy & v2 namespaces)
-keep class com.boskokg.flutter_blue_plus.** { *; }
-keep class com.jmx.flutter_blue_plus.** { *; }
-keep class com.lib.flutter_blue_plus.** { *; }

# Other Native Flutter Plugins
-keep class com.it_nomads.fluttersecurestorage.** { *; }
-keep class dev.steenbakker.mobile_scanner.** { *; }
-keep class com.baseflow.permissionhandler.** { *; }
-keep class com.eyedeadevelopment.fluttertts.** { *; }
-keep class com.csdcorp.speech_to_text.** { *; }
-keep class com.github.dart_lang.jni.** { *; }
-keep class net.nfet.flutter.printing.** { *; }
-keep class dev.fluttercommunity.plus.share.** { *; }

# AndroidX CameraX, Startup, WorkManager & Security Crypto
-keep class androidx.camera.** { *; }
-keep class androidx.startup.** { *; }
-keep class androidx.work.** { *; }
-keep class androidx.security.crypto.** { *; }
-keep class com.google.crypto.tink.** { *; }
-dontwarn com.google.errorprone.annotations.**
-dontwarn javax.annotation.**

# SQLite / Drift
-keep class org.sqlite.** { *; }
-keep class net.sqlcipher.** { *; }
-dontwarn org.sqlite.**

# Kotlin coroutines / serialization
-dontwarn kotlin.**
-dontwarn kotlinx.coroutines.**

# Optional Play Core deferred components referenced by Flutter embedding
-dontwarn com.google.android.play.core.**
