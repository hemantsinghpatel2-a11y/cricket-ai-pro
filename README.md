# CricketAI Pro

Complete Flutter mobile cricket performance, 3D biomechanics, Grassroots DRS, BLE wearable telemetry, and Unified Dual-AI Coach app for **Android 10+** and **iOS 15+**.

## Architecture Summary

- **`lib/core/dual_ai/biomechanics/`**
  - `math_engine.dart` — All 9 physics & 3D biomechanics formulas (TOF ball speed w/ gravity correction, 3D joint angle, batting front-knee window 110°–130°, bowling front-knee collapse >35°, coronal lateral trunk flexion >28° lumbar alert, hip-shoulder counter-rotation >30° mixed-action alert, landing load proxy ~5,000 N, bat swing efficiency %, DRS parabolic projection).
  - `injury_guard.dart` — Clinical spinal load, mixed-action, knee collapse, >8% pace-drop fatigue, and daily ball-cap alerts.
  - `drill_engine.dart` — Deterministic offline `Cause -> Consequence -> Drill (Sets × Reps)` engine + role-specific warmup routines.
  - `pose_scorer.dart` — 5-axis batting & 4-axis bowling 0–100 radar scorer + 33-keypoint MediaPipe landmark generator.
- **`lib/core/dual_ai/vision_engine/`**
  - `homography_solver.dart` — 3×3 DLT planar homography solver (2D px ↔ 20.12 m × 3.05 m pitch meters) + 4-corner manual calibration fallback.
  - `ekf_ball_tracker.dart` — Extended Kalman Filter 3D ball tracker with aerodynamic drag presets for Leather & Hard-Tennis balls.
  - `ball_stump_detector.dart` — Modular YOLOv8n/v11n TFLite/CoreML detector interface (`assets/models/cricket_ball_stumps.tflite`).
  - `auto_clipper.dart` — Dead-time removal (3s bowling / 4s batting) with `try/finally` Ephemeral RAM-only cleanup guarantee.
  - `high_fps_camera_channel.dart` — Dart bridge to native Android (`Camera2`) and iOS (`AVFoundation`) 1080p 60/120 FPS + 6s circular ring buffer plugins.
- **`lib/core/dual_ai/coach_ai/`**
  - `gemini_coach_service.dart` — JSON-telemetry-grounded Gemini API client + seamless offline deterministic EN/HI/Hinglish coaching engine.
  - `voice_coach_loop.dart` — Hands-free TTS/STT net loop.
- **`lib/core/database/`**
  - All **13 typed Drift SQLite tables** (`users`, `sessions`, `deliveries`, `pose_telemetry`, `bat_kinematics`, `injury_alerts`, `drill_prescriptions`, `wearable_events`, `coach_notes`, `skill_attempts`, `ai_coach_messages`, `academies`, `academy_credits`) with UUID primary keys, indices, DAOs, and realistic `DemoDataSeeder`.
- **`assets/3d/swing_viewer.html`** — Zero-CDN offline interactive 360° 3D bat swing WebGL/Canvas3D viewer.
- **Native Plugins**
  - Android: `android/app/src/main/kotlin/com/cricketai/pro/cricket_ai_pro/HighFpsCameraPlugin.kt`
  - iOS: `ios/Runner/HighFpsCameraPlugin.swift`

## Placing Your TFLite Model

Drop your quantized YOLOv8n/v11n TFLite detector into:
```
assets/models/cricket_ball_stumps.tflite
```
Expected label classes: `0: cricket_ball_leather`, `1: cricket_ball_tennis`, `2: stump_striker`, `3: stump_nonstriker`, `4: bat_blade`.

## Running with Gemini API Key (Optional)

The app works **100% offline** via the deterministic Edge Coaching Engine by default. To enable live Gemini responses in the Inbuilt AI Coach:

```bash
flutter run --dart-define=GEMINI_API_KEY=your_gemini_api_key_here
```

## Verification

```bash
flutter analyze
flutter test
```

## All 12 Screens

1. Onboarding & Profile Setup (`/onboarding`)
2. Home Command Dashboard (`/home`)
3. Guided AR Camera Calibration (`/calibrate`)
4. Live Net & Match Recording HUD (`/live`)
5. Multi-Angle 2-Phone QR / 6-Code Pairing (`/pairing`)
6. Instant Replay, 33-Keypoint Skeleton & Telestrator (`/replay`)
7. Session Analytics Hub — 5 Tabs + PDF & WhatsApp Export (`/analytics`)
8. 360° 3D Bat Kinematics Studio — All 11 Live Metrics (`/bat-studio`)
9. Inbuilt Multilingual AI Coach — Chat + Voice Orb (`/coach`)
10. BLE Hardware Hub — Bat IMU, 200 Hz Wristband & Simulator (`/hardware`)
11. 6 Legend Skill Challenges, Digital Passport & Rivalry (`/challenges`)
12. Academy Hub, Pooled Credits, Tiers, Privacy & Data Wipe (`/academy`)
