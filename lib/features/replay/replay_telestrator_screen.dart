import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/models/unified_telemetry.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/video_storage_service.dart';
import '../../core/theme/app_theme.dart';
import '../analytics/widgets/cricket_painters.dart';

/// Screen 6: REAL Video Replay (`VideoPlayerController.file`) + Telestrator Markup + Notes.
/// Shows a clean empty state when no real video has been recorded or imported yet.
class ReplayTelestratorScreen extends ConsumerStatefulWidget {
  const ReplayTelestratorScreen({super.key});

  @override
  ConsumerState<ReplayTelestratorScreen> createState() =>
      _ReplayTelestratorScreenState();
}

class _ReplayTelestratorScreenState
    extends ConsumerState<ReplayTelestratorScreen> {
  VideoPlayerController? _videoCtrl;
  String? _loadedPath;
  double _playbackSpeed = 1.0;
  bool _showSkeleton = true;
  TelestratorTool _tool = TelestratorTool.line;
  Color _penColor = AppColors.accent;
  final List<TelestratorStroke> _strokes = [];
  TelestratorStroke? _activeStroke;
  final _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _videoCtrl?.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _ensureVideoLoaded(String? clipPath) async {
    if (clipPath == _loadedPath) return;
    _loadedPath = clipPath;
    final prev = _videoCtrl;
    _videoCtrl = null;
    await prev?.dispose();

    if (clipPath == null || clipPath.isEmpty || !File(clipPath).existsSync()) {
      if (mounted) setState(() {});
      return;
    }

    final ctrl = VideoPlayerController.file(File(clipPath));
    try {
      await ctrl.initialize();
      await ctrl.setLooping(true);
      await ctrl.setPlaybackSpeed(_playbackSpeed);
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      ctrl.addListener(() {
        if (mounted) setState(() {});
      });
      setState(() => _videoCtrl = ctrl);
    } catch (_) {
      await ctrl.dispose();
      if (mounted) setState(() {});
    }
  }

  Future<void> _importFromGallery() async {
    final savedPath = await VideoStorageService.pickVideoFromGallery();
    if (savedPath == null) return;
    final durationMs = await VideoStorageService.readVideoDurationMs(savedPath);
    final s = ref.read(appSettingsProvider);
    final entry = UnifiedDeliveryTelemetry(
      deliveryId: 'gal-${DateTime.now().millisecondsSinceEpoch % 100000}',
      sessionId: 'gallery-import',
      timestamp: DateTime.now(),
      ballFlight: BallFlightMetrics(
        speedKph: 0,
        swingDeg: 0,
        spinDeg: 0,
        spinRpm: 0,
        releasePos: const Vec3(0, 0, 0),
        bouncePos: const Vec3(0, 0, 0),
        stumpCrossPos: const Vec3(0, 0, 0),
        trajectory3d: const [],
        drs: const DrsPrediction(
          pitching: DrsPitching.inLine,
          impact: DrsImpact.inLine,
          wickets: DrsWickets.umpiresCall,
          predictedStumpX: 0,
          predictedStumpZ: 0,
          overlapFraction: 0,
          originalDecisionOut: false,
        ),
        lengthLabel: 'Unmeasured',
        lineLabel: 'Unmeasured',
        ballType: s.ballType,
        feedType: s.feedType,
        confidence: 0,
      ),
      pose: const PoseTelemetryData(
        landmarks: [],
        stanceScore: 0,
        headTiltDeg: 0,
        eyeSteadinessScore: 0,
        backliftPlaneDeg: 0,
        frontKneeFlexionDeg: 0,
        contactPadOffsetCm: 0,
        runupStrideM: 0,
        approachSpeedKph: 0,
        frontKneeCollapseDeg: 0,
        landingLoadN: 0,
        releaseHeightM: 0,
        lateralTrunkFlexionDeg: 0,
        hipShoulderSepDeg: 0,
        bat5Axis: {},
        bowl4Axis: {},
      ),
      batKinematics: const BatKinematicsData(
        source: 'none',
        maxBatSpeedKph: 0,
        impactBatSpeedKph: 0,
        powerWatts: 0,
        efficiencyPct: 0,
        timeToImpactMs: 0,
        backliftAngleDeg: 0,
        backliftDirDeg: 0,
        downswingAngleDeg: 0,
        downswingDirDeg: 0,
        batFaceAngleDeg: 0,
        followThroughAngleDeg: 0,
        swing3dPoints: [],
      ),
      alerts: const [],
      prescriptions: const [],
      clipPath: savedPath,
      clipDurationMs: durationMs,
      sourceLabel: 'Gallery Import',
    );
    ref.read(deliveriesProvider.notifier).addDelivery(entry);
    ref.read(selectedDeliveryIdProvider.notifier).select(entry.deliveryId);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final t = AppStrings(s.language);
    final allClips = ref.watch(deliveriesProvider);
    final d = ref.watch(selectedDeliveryProvider);

    if (allClips.isEmpty || d == null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.replayTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.video_library_outlined, size: 52, color: AppColors.textMuted),
                const SizedBox(height: 12),
                const Text(
                  'No recordings yet — Open Camera to start a session',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () => context.push('/live'),
                  icon: const Icon(Icons.videocam),
                  label: const Text('Open Camera'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _importFromGallery,
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Import Video from Gallery'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Load real video when selection changes.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ensureVideoLoaded(d.clipPath);
    });

    final vc = _videoCtrl;
    final hasVideo = vc != null && vc.value.isInitialized;
    final durationMs = hasVideo ? vc.value.duration.inMilliseconds : 0;
    final posMs = hasVideo ? vc.value.position.inMilliseconds.clamp(0, durationMs) : 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.replayTitle),
        actions: [
          IconButton(
            tooltip: 'Import Video from Gallery',
            onPressed: _importFromGallery,
            icon: const Icon(Icons.video_library_outlined, color: AppColors.secondary),
          ),
          IconButton(
            tooltip: 'Undo stroke',
            onPressed: _strokes.isEmpty ? null : () => setState(() => _strokes.removeLast()),
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'Clear markup',
            onPressed: _strokes.isEmpty ? null : () => setState(_strokes.clear),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Clip selector
          if (allClips.length > 1)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DropdownButtonFormField<String>(
                initialValue: d.deliveryId,
                decoration: const InputDecoration(labelText: 'Select Recorded Clip', isDense: true),
                items: allClips
                    .map(
                      (c) => DropdownMenuItem(
                        value: c.deliveryId,
                        child: Text(
                          '${c.deliveryId} • ${c.sourceLabel}'
                          '${c.clipDurationMs != null ? " (${(c.clipDurationMs! / 1000).toStringAsFixed(1)}s)" : ""}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (id) {
                  if (id != null) {
                    ref.read(selectedDeliveryIdProvider.notifier).select(id);
                  }
                },
              ),
            ),

          // REAL Video Player + Skeleton + Telestrator Drawing Layer
          Container(
            height: 300,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: GestureDetector(
                onPanStart: (details) {
                  final st = TelestratorStroke(
                    tool: _tool,
                    color: _penColor,
                    points: [details.localPosition],
                  );
                  setState(() {
                    _activeStroke = st;
                    _strokes.add(st);
                  });
                },
                onPanUpdate: (details) {
                  final st = _activeStroke;
                  if (st == null) return;
                  setState(() {
                    if (_tool == TelestratorTool.pen || _tool == TelestratorTool.angle) {
                      if (st.points.length < (_tool == TelestratorTool.angle ? 3 : 200)) {
                        st.points.add(details.localPosition);
                      } else if (_tool == TelestratorTool.angle) {
                        st.points[2] = details.localPosition;
                      }
                    } else {
                      if (st.points.length == 1) {
                        st.points.add(details.localPosition);
                      } else {
                        st.points[1] = details.localPosition;
                      }
                    }
                  });
                },
                onPanEnd: (_) => _activeStroke = null,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (hasVideo)
                      Center(
                        child: AspectRatio(
                          aspectRatio: vc.value.aspectRatio,
                          child: VideoPlayer(vc),
                        ),
                      )
                    else if (_showSkeleton && d.hasMeasuredPose && d.pose.landmarks.length == 33)
                      CustomPaint(
                        painter: Skeleton3DPainter(
                          landmarks: d.pose.landmarks,
                          lateralFlexionDeg: d.pose.lateralTrunkFlexionDeg,
                          kneeFlexionDeg: d.pose.frontKneeFlexionDeg,
                        ),
                      )
                    else
                      const Center(
                        child: Text(
                          'Snapshot saved (no video file attached)',
                          style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                        ),
                      ),
                    CustomPaint(painter: TelestratorPainter(strokes: _strokes)),
                    Positioned(
                      bottom: 8,
                      right: 10,
                      child: StatusPill(
                        label: '${posMs}ms / ${durationMs}ms • ${_playbackSpeed}x',
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Real Playback Controls & Slow-Motion Chips
          ProCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              children: [
                if (hasVideo)
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          vc.value.isPlaying ? vc.pause() : vc.play();
                        },
                        icon: Icon(
                          vc.value.isPlaying ? Icons.pause_circle : Icons.play_circle,
                          size: 34,
                          color: AppColors.primary,
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          min: 0,
                          max: (durationMs <= 0 ? 1 : durationMs).toDouble(),
                          value: posMs.toDouble(),
                          activeColor: AppColors.primary,
                          onChanged: (v) {
                            vc.seekTo(Duration(milliseconds: v.round()));
                          },
                        ),
                      ),
                    ],
                  ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    ...[0.25, 0.5, 1.0].map((sp) => ChoiceChip(
                          label: Text('${sp}x'),
                          selected: _playbackSpeed == sp,
                          onSelected: (_) {
                            setState(() => _playbackSpeed = sp);
                            _videoCtrl?.setPlaybackSpeed(sp);
                          },
                        )),
                    if (d.hasMeasuredPose)
                      FilterChip(
                        label: const Text('33-Pt Pose'),
                        selected: _showSkeleton,
                        onSelected: (v) => setState(() => _showSkeleton = v),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Telestrator Tool Bar & Colors
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Telestrator Markup Tools', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: TelestratorTool.values
                      .map((tool) => ChoiceChip(
                            label: Text(tool.name.toUpperCase(), style: const TextStyle(fontSize: 11)),
                            selected: _tool == tool,
                            onSelected: (_) => setState(() => _tool = tool),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text('Ink:', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    const SizedBox(width: 8),
                    ...[AppColors.accent, AppColors.primary, AppColors.danger, AppColors.secondary, Colors.white]
                        .map((c) => GestureDetector(
                              onTap: () => setState(() => _penColor = c),
                              child: Container(
                                margin: const EdgeInsets.only(right: 8),
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: c,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: _penColor == c ? Colors.white : Colors.transparent,
                                    width: 2.5,
                                  ),
                                ),
                              ),
                            )),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Real Coach Timestamp Notes
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Timestamp Notes', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _noteCtrl,
                        decoration: const InputDecoration(hintText: 'Add technical cue at this frame...'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      onPressed: () {
                        final text = _noteCtrl.text.trim();
                        if (text.isEmpty) return;
                        ref.read(deliveriesProvider.notifier).addNoteToDelivery(
                              d.deliveryId,
                              '[${posMs}ms] $text',
                            );
                        _noteCtrl.clear();
                      },
                      icon: const Icon(Icons.send),
                    ),
                  ],
                ),
                ...d.notes.map(
                  (n) => Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text('• $n', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
