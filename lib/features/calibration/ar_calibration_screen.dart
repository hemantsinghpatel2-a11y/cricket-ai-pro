import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/dual_ai/vision_engine/homography_solver.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Screen 3: Real AR Camera Calibration using Flutter's official `camera` plugin
/// with runtime permission flow, lifecycle safety, back/front camera switch,
/// and draggable 4-corner manual homography fallback.
class ArCalibrationScreen extends ConsumerStatefulWidget {
  const ArCalibrationScreen({super.key});

  @override
  ConsumerState<ArCalibrationScreen> createState() =>
      _ArCalibrationScreenState();
}

class _ArCalibrationScreenState extends ConsumerState<ArCalibrationScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  List<CameraDescription> _cameras = const [];
  int _cameraIdx = 0;
  bool _manualMode = false;
  bool _initializing = false;
  bool _permissionDenied = false;
  bool _permanentlyDenied = false;
  String? _errorText;

  final List<Offset> _corners = [
    const Offset(0.22, 0.78),
    const Offset(0.78, 0.78),
    const Offset(0.60, 0.28),
    const Offset(0.40, 0.28),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkPermissionAndInitCamera();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final ctrl = _controller;
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      if (ctrl != null) {
        _controller = null;
        ctrl.dispose();
        if (mounted) setState(() {});
      }
    } else if (state == AppLifecycleState.resumed && !_permissionDenied) {
      _initCamera();
    }
  }

  Future<void> _checkPermissionAndInitCamera() async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      if (mounted) {
        setState(() => _errorText = 'Live camera preview is available on Android and iOS devices.');
      }
      return;
    }

    final status = await Permission.camera.request();
    if (!mounted) return;
    if (status.isGranted) {
      setState(() {
        _permissionDenied = false;
        _permanentlyDenied = false;
        _errorText = null;
      });
      await _initCamera();
    } else {
      setState(() {
        _permissionDenied = true;
        _permanentlyDenied = status.isPermanentlyDenied;
      });
    }
  }

  Future<void> _initCamera() async {
    if (_initializing) return;
    _initializing = true;
    try {
      if (_cameras.isEmpty) {
        _cameras = await availableCameras();
      }
      if (_cameras.isEmpty) {
        if (mounted) setState(() => _errorText = 'No camera sensor found on this device.');
        return;
      }
      final prev = _controller;
      _controller = null;
      await prev?.dispose();

      final ctrl = CameraController(
        _cameras[_cameraIdx % _cameras.length],
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await ctrl.initialize();
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _controller = ctrl;
        _errorText = null;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _errorText = 'Failed to open camera: $e');
      }
    } finally {
      _initializing = false;
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    _cameraIdx = (_cameraIdx + 1) % _cameras.length;
    await _initCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final t = AppStrings(s.language);
    final solver = HomographySolver.fromFourCorners(
      imagePoints: _corners.map((o) => Point2D(o.dx * 1000, o.dy * 1000)).toList(),
      battingOnlyThreeStumps: s.sessionMode == SessionMode.battingOnly,
    );
    final confidence = solver.validateCalibration(
      _corners.map((o) => Point2D(o.dx * 1000, o.dy * 1000)).toList(),
    );
    final ctrl = _controller;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.calibrationTitle),
        actions: [
          if (_cameras.length > 1)
            IconButton(
              tooltip: 'Switch Camera',
              onPressed: _switchCamera,
              icon: const Icon(Icons.cameraswitch_outlined),
            ),
          TextButton.icon(
            onPressed: () => setState(() => _manualMode = !_manualMode),
            icon: Icon(_manualMode ? Icons.auto_fix_high : Icons.touch_app, size: 18),
            label: Text(_manualMode ? 'Auto AR' : '4-Point'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: SessionMode.values
                  .map((m) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(m.label),
                          selected: s.sessionMode == m,
                          onSelected: (_) =>
                              ref.read(appSettingsProvider.notifier).setSessionMode(m),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),

          // REAL CameraPreview + AR Stump Alignment Overlay
          Container(
            height: 360,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.black,
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.45)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: _buildCameraBody(ctrl, s.sessionMode, confidence),
            ),
          ),
          const SizedBox(height: 14),

          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Real Hardware Status', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 8),
                _statusRow(
                  'Camera Permission',
                  _permissionDenied ? 'Denied — tap Grant above' : 'Granted',
                  !_permissionDenied,
                ),
                _statusRow(
                  'Active Camera Sensor',
                  ctrl != null && ctrl.value.isInitialized
                      ? '${ctrl.description.lensDirection.name.toUpperCase()} • ${ctrl.description.sensorOrientation}°'
                      : 'Initializing...',
                  ctrl != null && ctrl.value.isInitialized,
                ),
                _statusRow(
                  'Homography Alignment',
                  '${(confidence * 100).toStringAsFixed(0)}% geometry score',
                  confidence >= 0.65,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Feed Mode & Ball Preset', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: FeedType.values
                      .map((f) => ChoiceChip(
                            label: Text(f.label),
                            selected: s.feedType == f,
                            onSelected: (_) =>
                                ref.read(appSettingsProvider.notifier).setFeedType(f),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: BallType.values
                      .map((b) => ChoiceChip(
                            label: Text(b.label, style: const TextStyle(fontSize: 11)),
                            selected: s.ballType == b,
                            onSelected: (_) =>
                                ref.read(appSettingsProvider.notifier).setBallType(b),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          ElevatedButton.icon(
            onPressed: _permissionDenied ? _checkPermissionAndInitCamera : () => context.push('/live'),
            icon: const Icon(Icons.videocam),
            label: Text(_permissionDenied ? 'Grant Camera Permission' : 'Open Live AI & Video Recorder'),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraBody(CameraController? ctrl, SessionMode mode, double confidence) {
    if (_permissionDenied) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.no_photography_outlined, color: AppColors.danger, size: 40),
              const SizedBox(height: 10),
              const Text(
                'Camera permission is required to align the pitch and run live AI tracking.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: _permanentlyDenied ? openAppSettings : _checkPermissionAndInitCamera,
                icon: Icon(_permanentlyDenied ? Icons.settings : Icons.camera_alt),
                label: Text(_permanentlyDenied ? 'Open App Settings' : 'Grant Camera Permission'),
              ),
            ],
          ),
        ),
      );
    }
    if (_errorText != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(_errorText!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textSecondary)),
        ),
      );
    }
    if (ctrl == null || !ctrl.value.isInitialized) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        return Stack(
          fit: StackFit.expand,
          children: [
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: ctrl.value.previewSize?.height ?? w,
                height: ctrl.value.previewSize?.width ?? h,
                child: CameraPreview(ctrl),
              ),
            ),
            CustomPaint(
              size: Size(w, h),
              painter: _CalibrationGuidePainter(mode: mode, corners: _corners),
            ),
            if (_manualMode)
              ...List.generate(_corners.length, (i) {
                final px = _corners[i].dx * w;
                final py = _corners[i].dy * h;
                return Positioned(
                  left: px - 15,
                  top: py - 15,
                  child: GestureDetector(
                    onPanUpdate: (d) {
                      setState(() {
                        _corners[i] = Offset(
                          (_corners[i].dx + d.delta.dx / w).clamp(0.06, 0.94),
                          (_corners[i].dy + d.delta.dy / h).clamp(0.10, 0.92),
                        );
                      });
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accent,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
                      ),
                    ),
                  ),
                );
              }),
            Positioned(
              top: 10,
              left: 10,
              child: StatusPill(
                label: 'Homography ${(confidence * 100).toStringAsFixed(0)}%',
                color: confidence >= 0.65 ? AppColors.primary : AppColors.accent,
              ),
            ),
            Positioned(
              bottom: 10,
              left: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _manualMode
                      ? 'Drag corners 1–4 onto pitch edges.'
                      : mode.guidance,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11.5, color: Colors.white),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _statusRow(String label, String value, bool ok) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(ok ? Icons.check_circle : Icons.info_outline,
                color: ok ? AppColors.primary : AppColors.accent, size: 17),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600))),
            Text(value, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
          ],
        ),
      );
}

class _CalibrationGuidePainter extends CustomPainter {
  _CalibrationGuidePainter({required this.mode, required this.corners});
  final SessionMode mode;
  final List<Offset> corners;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(corners[0].dx * w, corners[0].dy * h)
      ..lineTo(corners[1].dx * w, corners[1].dy * h)
      ..lineTo(corners[2].dx * w, corners[2].dy * h)
      ..lineTo(corners[3].dx * w, corners[3].dy * h)
      ..close();

    canvas.drawPath(path, Paint()..color = AppColors.primary.withValues(alpha: 0.12));
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    final boxPaint = Paint()
      ..color = AppColors.secondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    if (mode == SessionMode.sideOnSpineLoad) {
      canvas.drawLine(
        Offset(w * 0.5, 20),
        Offset(w * 0.5, h - 20),
        Paint()..color = AppColors.accent..strokeWidth = 2,
      );
      canvas.drawLine(Offset(20, h * 0.72), Offset(w - 20, h * 0.72), boxPaint);
    } else {
      canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.30), width: 34, height: 42), boxPaint);
      if (mode == SessionMode.fullTracking || mode == SessionMode.matchDrs) {
        canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.74), width: 70, height: 64), boxPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CalibrationGuidePainter old) => true;
}
