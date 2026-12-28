# Flutter Wrapper & Generated Plugin Rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Native CricketAI Pro High-FPS Camera Plugin
-keep class com.cricketai.pro.cricket_ai_pro.** { *; }

# Google ML Kit Pose Detection & Vision Commons
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.odml.**
-dontwarn com.google.android.gms.**
-keepattributes Signature, *Annotation*

# TensorFlow Lite (tflite_flutter)
-keep class org.tensorflow.lite.** { *; }
-keepclassmembers class org.tensorflow.lite.** { *; }
-dontwarn org.tensorflow.lite.**
-keep class org.tensorflow.lite.nnapi.** { *; }
-keep class org.tensorflow.lite.gpu.** { *; }

# AndroidX Security / Flutter Secure Storage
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
