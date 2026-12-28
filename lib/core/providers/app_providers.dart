import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../database/demo_data.dart';
import '../dual_ai/coach_ai/gemini_coach_service.dart';
import '../dual_ai/coach_ai/voice_coach_loop.dart';
import '../dual_ai/vision_engine/auto_clipper.dart';
import '../dual_ai/vision_engine/ball_stump_detector.dart';
import '../dual_ai/vision_engine/high_fps_camera_channel.dart';
import '../dual_ai/vision_engine/live_frame_pipeline.dart';
import '../dual_ai/vision_engine/mediapipe_pose_service.dart';
import '../models/enums.dart';
import '../models/unified_telemetry.dart';
import '../services/ble_wearable_service.dart';
import '../services/multi_angle_sync_service.dart';
import '../services/secure_key_store.dart';

/// Singleton Drift database provider.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Core service providers.
final cameraChannelProvider = Provider<HighFpsCameraChannel>((ref) {
  return HighFpsCameraChannel();
});

final poseServiceProvider = Provider<MediaPipePoseService>((ref) {
  final service = MediaPipePoseService();
  ref.onDispose(service.dispose);
  return service;
});

final ballDetectorProvider = Provider<BallStumpDetector>((ref) {
  final detector = BallStumpDetector();
  ref.onDispose(detector.dispose);
  return detector;
});

final autoClipperProvider = Provider<AutoClipperEngine>((ref) {
  final clipper = AutoClipperEngine();
  ref.onDispose(clipper.dispose);
  return clipper;
});

final liveFramePipelineProvider = Provider<LiveFramePipeline>((ref) {
  final pipeline = LiveFramePipeline(
    cameraChannel: ref.watch(cameraChannelProvider),
    poseService: ref.watch(poseServiceProvider),
    ballDetector: ref.watch(ballDetectorProvider),
    autoClipper: ref.watch(autoClipperProvider),
  );
  ref.onDispose(pipeline.dispose);
  return pipeline;
});

final bleWearableServiceProvider = Provider<BleWearableService>((ref) {
  final service = BleWearableService();
  ref.onDispose(service.dispose);
  return service;
});

final multiAngleSyncProvider = Provider<MultiAngleSyncService>((ref) {
  final service = MultiAngleSyncService();
  ref.onDispose(service.dispose);
  return service;
});

final secureKeyStoreProvider = Provider<SecureKeyStore>((ref) {
  return SecureKeyStore();
});

/// Runtime Gemini API key state:
/// Precedence: 1) Device key stored via flutter_secure_storage -> 2) --dart-define=GEMINI_API_KEY
class GeminiApiKeyNotifier extends Notifier<String?> {
  static const String _buildKey = String.fromEnvironment('GEMINI_API_KEY');

  bool _loadedFromStorage = false;
  bool get isFromSecureStorage => _loadedFromStorage && (state?.isNotEmpty ?? false);
  bool get isFromBuildDefine => !_loadedFromStorage && _buildKey.isNotEmpty;

  @override
  String? build() {
    Future.microtask(_hydrate);
    return _buildKey.isEmpty ? null : _buildKey;
  }

  Future<void> _hydrate() async {
    try {
      final stored = await ref.read(secureKeyStoreProvider).readGeminiApiKey();
      if (stored != null && stored.isNotEmpty) {
        _loadedFromStorage = true;
        state = stored;
      }
    } catch (_) {
      // Never crash on unavailable/corrupt Keystore.
    }
  }

  Future<void> saveKey(String newKey) async {
    final trimmed = newKey.trim();
    try {
      await ref.read(secureKeyStoreProvider).saveGeminiApiKey(trimmed);
    } catch (_) {}
    if (trimmed.isEmpty) {
      _loadedFromStorage = false;
      state = _buildKey.isEmpty ? null : _buildKey;
    } else {
      _loadedFromStorage = true;
      state = trimmed;
    }
  }

  Future<void> clearKey() async {
    await ref.read(secureKeyStoreProvider).clearGeminiApiKey();
    _loadedFromStorage = false;
    state = _buildKey.isEmpty ? null : _buildKey;
  }
}

final geminiApiKeyProvider =
    NotifierProvider<GeminiApiKeyNotifier, String?>(
  GeminiApiKeyNotifier.new,
);

final geminiCoachServiceProvider = Provider<GeminiCoachService>((ref) {
  final key = ref.watch(geminiApiKeyProvider);
  return GeminiCoachService(apiKey: (key == null || key.isEmpty) ? null : key);
});

final voiceCoachLoopProvider = Provider<VoiceCoachLoop>((ref) {
  final loop = VoiceCoachLoop();
  ref.onDispose(loop.dispose);
  return loop;
});

/// Editable player settings & preferences state.
class AppSettingsState {
  const AppSettingsState({
    this.onboardingCompleted = false,
    this.playerName = 'Rohan Kulkarni',
    this.role = PlayerRole.allRounder,
    this.battingHand = BattingHand.right,
    this.bowlingArm = BowlingArm.right,
    this.bowlingAngle = BowlingAngle.overTheWicket,
    this.bowlingStyle = BowlingStyle.fastMedium,
    this.ballType = BallType.leatherRed,
    this.bodyMassKg = 74.0,
    this.language = AppLanguage.english,
    this.privacyMode = PrivacyMode.ephemeral,
    this.subscriptionTier = SubscriptionTier.proSolo,
    this.voiceCoachEnabled = true,
    this.sessionMode = SessionMode.fullTracking,
    this.feedType = FeedType.liveBowler,
    this.streakCount = 14,
  });

  final bool onboardingCompleted;
  final String playerName;
  final PlayerRole role;
  final BattingHand battingHand;
  final BowlingArm bowlingArm;
  final BowlingAngle bowlingAngle;
  final BowlingStyle bowlingStyle;
  final BallType ballType;
  final double bodyMassKg;
  final AppLanguage language;
  final PrivacyMode privacyMode;
  final SubscriptionTier subscriptionTier;
  final bool voiceCoachEnabled;
  final SessionMode sessionMode;
  final FeedType feedType;
  final int streakCount;

  AppSettingsState copyWith({
    bool? onboardingCompleted,
    String? playerName,
    PlayerRole? role,
    BattingHand? battingHand,
    BowlingArm? bowlingArm,
    BowlingAngle? bowlingAngle,
    BowlingStyle? bowlingStyle,
    BallType? ballType,
    double? bodyMassKg,
    AppLanguage? language,
    PrivacyMode? privacyMode,
    SubscriptionTier? subscriptionTier,
    bool? voiceCoachEnabled,
    SessionMode? sessionMode,
    FeedType? feedType,
    int? streakCount,
  }) {
    return AppSettingsState(
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      playerName: playerName ?? this.playerName,
      role: role ?? this.role,
      battingHand: battingHand ?? this.battingHand,
      bowlingArm: bowlingArm ?? this.bowlingArm,
      bowlingAngle: bowlingAngle ?? this.bowlingAngle,
      bowlingStyle: bowlingStyle ?? this.bowlingStyle,
      ballType: ballType ?? this.ballType,
      bodyMassKg: bodyMassKg ?? this.bodyMassKg,
      language: language ?? this.language,
      privacyMode: privacyMode ?? this.privacyMode,
      subscriptionTier: subscriptionTier ?? this.subscriptionTier,
      voiceCoachEnabled: voiceCoachEnabled ?? this.voiceCoachEnabled,
      sessionMode: sessionMode ?? this.sessionMode,
      feedType: feedType ?? this.feedType,
      streakCount: streakCount ?? this.streakCount,
    );
  }
}

class AppSettingsNotifier extends Notifier<AppSettingsState> {
  @override
  AppSettingsState build() => const AppSettingsState();

  void update(AppSettingsState next) => state = next;
  void setLanguage(AppLanguage lang) => state = state.copyWith(language: lang);
  void setPrivacy(PrivacyMode mode) => state = state.copyWith(privacyMode: mode);
  void setSessionMode(SessionMode mode) => state = state.copyWith(sessionMode: mode);
  void setFeedType(FeedType feed) => state = state.copyWith(feedType: feed);
  void setBallType(BallType ball) => state = state.copyWith(ballType: ball);
  void toggleVoiceCoach() =>
      state = state.copyWith(voiceCoachEnabled: !state.voiceCoachEnabled);
  void completeOnboarding() => state = state.copyWith(onboardingCompleted: true);
  void setTier(SubscriptionTier tier) =>
      state = state.copyWith(subscriptionTier: tier);
}

final appSettingsProvider =
    NotifierProvider<AppSettingsNotifier, AppSettingsState>(
  AppSettingsNotifier.new,
);

/// Active in-memory session telemetry list (hydrated from DemoDataSeeder & live captures).
class DeliveriesNotifier extends Notifier<List<UnifiedDeliveryTelemetry>> {
  @override
  List<UnifiedDeliveryTelemetry> build() => DemoDataSeeder.buildSampleDeliveries();

  void addDelivery(UnifiedDeliveryTelemetry telemetry) {
    state = [telemetry, ...state];
  }

  void clearAll() {
    state = const [];
  }

  void resetDemo() {
    state = DemoDataSeeder.buildSampleDeliveries();
  }
}

final deliveriesProvider =
    NotifierProvider<DeliveriesNotifier, List<UnifiedDeliveryTelemetry>>(
  DeliveriesNotifier.new,
);

/// Selected delivery ID for Replay, Telestrator, 3D Bat Studio, and AI Coach grounding.
class SelectedDeliveryIdNotifier extends Notifier<String> {
  @override
  String build() => 'del-001';

  void select(String id) => state = id;
}

final selectedDeliveryIdProvider =
    NotifierProvider<SelectedDeliveryIdNotifier, String>(
  SelectedDeliveryIdNotifier.new,
);

final selectedDeliveryProvider = Provider<UnifiedDeliveryTelemetry?>((ref) {
  final list = ref.watch(deliveriesProvider);
  if (list.isEmpty) return null;
  final id = ref.watch(selectedDeliveryIdProvider);
  return list.firstWhere((d) => d.deliveryId == id, orElse: () => list.first);
});

/// AI Coach chat transcript state.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.isUser,
    required this.text,
    required this.timestamp,
    this.sourceLabel,
  });

  final String id;
  final bool isUser;
  final String text;
  final DateTime timestamp;
  final String? sourceLabel;
}

class CoachChatNotifier extends Notifier<List<ChatMessage>> {
  @override
  List<ChatMessage> build() => [
        ChatMessage(
          id: 'welcome-0',
          isUser: false,
          text:
              'Welcome back! I have 12 analyzed deliveries loaded (peak 135.2 km/h, '
              'bat efficiency 88%). Notice a critical lumbar side-bend alert (31.2°) on del-001. '
              'Ask me anything in English, Hindi, or Hinglish!',
          timestamp: DateTime.now(),
          sourceLabel: 'Offline Edge Coach',
        ),
      ];

  void addMessage(ChatMessage msg) {
    state = [...state, msg];
  }

  void clear() {
    state = const [];
  }
}

final coachChatProvider =
    NotifierProvider<CoachChatNotifier, List<ChatMessage>>(
  CoachChatNotifier.new,
);

/// Completed drills set.
class CompletedDrillsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String key) {
    final next = Set<String>.from(state);
    if (!next.add(key)) next.remove(key);
    state = next;
  }
}

final completedDrillsProvider =
    NotifierProvider<CompletedDrillsNotifier, Set<String>>(
  CompletedDrillsNotifier.new,
);
