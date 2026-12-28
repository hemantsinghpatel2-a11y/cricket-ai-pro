import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/dual_ai/biomechanics/pose_scorer.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../analytics/widgets/cricket_painters.dart';

/// Screen 6: Instant Replay, 33-Keypoint Skeleton, Side-by-Side Split Compare & Telestrator.
class ReplayTelestratorScreen extends ConsumerStatefulWidget {
  const ReplayTelestratorScreen({super.key});

  @override
  ConsumerState<ReplayTelestratorScreen> createState() =>
      _ReplayTelestratorScreenState();
}

class _ReplayTelestratorScreenState
    extends ConsumerState<ReplayTelestratorScreen> {
  double _playbackSpeed = 0.25;
  double _scrubPct = 0.62;
  bool _showSkeleton = true;
  bool _splitCompare = false;
  TelestratorTool _tool = TelestratorTool.line;
  Color _penColor = AppColors.accent;
  final List<TelestratorStroke> _strokes = [];
  TelestratorStroke? _activeStroke;
  final _noteCtrl = TextEditingController();
  final List<String> _savedNotes = [];

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final t = AppStrings(s.language);
    final d = ref.watch(selectedDeliveryProvider);

    if (d == null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.replayTitle)),
        body: const Center(child: Text('No deliveries recorded yet.')),
      );
    }

    final proLandmarks = PoseScorer.syntheticCricketPose(
      sideBendDeg: 18.0,
      kneeFlexDeg: 122.0,
      bowlingAction: true,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(t.replayTitle),
        actions: [
          IconButton(
            tooltip: 'Split-Screen Pro Compare',
            onPressed: () => setState(() => _splitCompare = !_splitCompare),
            icon: Icon(
              Icons.compare,
              color: _splitCompare ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
          IconButton(
            tooltip: 'Undo stroke',
            onPressed: _strokes.isEmpty
                ? null
                : () => setState(() => _strokes.removeLast()),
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
          // Interactive Frame Canvas with Skeleton + Telestrator Overlay
          Container(
            height: 290,
            decoration: BoxDecoration(
              color: const Color(0xFF0A1118),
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
                    if (_tool == TelestratorTool.pen ||
                        _tool == TelestratorTool.angle) {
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
                    if (_splitCompare)
                      Row(
                        children: [
                          Expanded(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                if (_showSkeleton)
                                  CustomPaint(
                                    painter: Skeleton3DPainter(
                                      landmarks: d.pose.landmarks,
                                      lateralFlexionDeg: d.pose.lateralTrunkFlexionDeg,
                                      kneeFlexionDeg: d.pose.frontKneeFlexionDeg,
                                    ),
                                  ),
                                const Positioned(
                                  top: 8,
                                  left: 8,
                                  child: StatusPill(label: 'YOU', color: AppColors.accent),
                                ),
                              ],
                            ),
                          ),
                          Container(width: 1.5, color: AppColors.border),
                          Expanded(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CustomPaint(
                                  painter: Skeleton3DPainter(
                                    landmarks: proLandmarks,
                                    lateralFlexionDeg: 18.0,
                                    kneeFlexionDeg: 122.0,
                                  ),
                                ),
                                const Positioned(
                                  top: 8,
                                  left: 8,
                                  child: StatusPill(label: 'PRO REF', color: AppColors.primary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    else if (_showSkeleton)
                      CustomPaint(
                        painter: Skeleton3DPainter(
                          landmarks: d.pose.landmarks,
                          lateralFlexionDeg: d.pose.lateralTrunkFlexionDeg,
                          kneeFlexionDeg: d.pose.frontKneeFlexionDeg,
                        ),
                      ),
                    CustomPaint(painter: TelestratorPainter(strokes: _strokes)),
                    Positioned(
                      bottom: 8,
                      right: 10,
                      child: StatusPill(
                        label: '${(_scrubPct * 3000).round()} ms • ${_playbackSpeed}x',
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Frame Scrubber & Slow-Mo Chips
          ProCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              children: [
                Slider(
                  value: _scrubPct,
                  activeColor: AppColors.primary,
                  onChanged: (v) => setState(() => _scrubPct = v),
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    ...[0.1, 0.25, 0.5, 1.0].map((sp) => ChoiceChip(
                          label: Text('${sp}x'),
                          selected: _playbackSpeed == sp,
                          onSelected: (_) => setState(() => _playbackSpeed = sp),
                        )),
                    FilterChip(
                      label: const Text('33-Pt'),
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

          // Coach Voice & Text Notes
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Coach Timestamp Notes', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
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
                        if (_noteCtrl.text.trim().isEmpty) return;
                        setState(() {
                          _savedNotes.insert(
                            0,
                            '[${(_scrubPct * 3000).round()}ms] ${_noteCtrl.text.trim()}',
                          );
                          _noteCtrl.clear();
                        });
                      },
                      icon: const Icon(Icons.send),
                    ),
                  ],
                ),
                ..._savedNotes.map(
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
