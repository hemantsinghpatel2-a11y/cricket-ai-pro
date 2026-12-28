import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/enums.dart';
import '../../models/unified_telemetry.dart';

/// Unified AI Coach service combining:
/// 1) Streaming Gemini API client (strictly grounded in provided telemetry JSON)
/// 2) Seamless 100% offline deterministic NLG coaching engine (EN / HI / Hinglish)
class GeminiCoachService {
  GeminiCoachService({this.apiKey, http.Client? client})
      : _client = client ?? http.Client();

  final String? apiKey;
  final http.Client _client;

  static const String defaultModel = 'gemini-2.5-flash';

  String buildSystemPrompt({
    required AppLanguage language,
    required String playerProfileSummary,
    required UnifiedDeliveryTelemetry? currentDelivery,
    required String recentSessionsSummary,
  }) {
    final langName = switch (language) {
      AppLanguage.english => 'English',
      AppLanguage.hindi => 'Hindi (Devanagari script)',
      AppLanguage.hinglish => 'Hinglish (natural Hindi-English mix in Roman script)',
    };
    return '''
You are CricketAI Pro's elite biomechanical & tactical cricket coach.
Strict grounding rules:
1. Ground every single number strictly in the telemetry JSON provided below. NEVER invent speeds, angles, RPM, or distances.
2. Always format technical corrections as:
   **Root Cause** -> **Match Consequence** -> **Specific Drill (Sets × Reps)**
3. Respond concisely and encouragingly in $langName.
4. Support session comparison, 7-day personalized plans, warmup/mobility routines, and DRS/wagon-wheel insights.

Player Profile:
$playerProfileSummary

Recent Sessions Summary:
$recentSessionsSummary

Current Delivery Telemetry JSON:
${currentDelivery?.toPrettyJson() ?? '{}'}
''';
  }

  /// Generates a short live net voice readout (TTS-ready, 1–2 crisp sentences).
  String buildLiveVoiceReadout({
    required UnifiedDeliveryTelemetry telemetry,
    required AppLanguage language,
    required bool focusOnBatting,
  }) {
    final bf = telemetry.ballFlight;
    final pose = telemetry.pose;
    final bat = telemetry.batKinematics;
    final warning = telemetry.alerts.isNotEmpty ? telemetry.alerts.first : null;

    if (focusOnBatting) {
      return switch (language) {
        AppLanguage.english =>
          'Bat impact speed ${bat.impactBatSpeedKph.toStringAsFixed(0)} km/h, '
              'efficiency ${bat.efficiencyPct.toStringAsFixed(0)} percent, '
              'front knee ${pose.frontKneeFlexionDeg.toStringAsFixed(0)} degrees. '
              '${bat.efficiencyPct >= 85 ? "Great balance!" : "Delay downswing slightly for peak contact."}',
        AppLanguage.hindi =>
          'बैट इम्पैक्ट स्पीड ${bat.impactBatSpeedKph.toStringAsFixed(0)} किलोमीटर प्रति घंटा, '
              'एफिशिएंसी ${bat.efficiencyPct.toStringAsFixed(0)} प्रतिशत, '
              'फ्रंट नी ${pose.frontKneeFlexionDeg.toStringAsFixed(0)} डिग्री।',
        AppLanguage.hinglish =>
          'Bat impact speed ${bat.impactBatSpeedKph.toStringAsFixed(0)} km/h, '
              'efficiency ${bat.efficiencyPct.toStringAsFixed(0)} percent, '
              'front knee ${pose.frontKneeFlexionDeg.toStringAsFixed(0)} degree. '
              '${bat.efficiencyPct >= 85 ? "Zabardast balance!" : "Downswing thoda late rakho timing ke liye."}',
      };
    }

    final swingDir = bf.swingDeg >= 0 ? 'in-swing' : 'out-swing';
    return switch (language) {
      AppLanguage.english =>
        '${bf.speedKph.toStringAsFixed(0)} km/h, ${bf.lengthLabel.toLowerCase()} length ${bf.lineLabel.toLowerCase()}, '
            '${bf.swingDeg.abs().toStringAsFixed(1)} degree $swingDir.'
            '${warning != null ? " Warning: ${warning.alertType == 'LUMBAR_LATERAL_FLEXION' ? 'side-bend reached ${warning.measuredValue.toStringAsFixed(0)} degrees — keep your trunk upright.' : warning.message}" : " Clean spinal corridor!"}',
      AppLanguage.hindi =>
        '${bf.speedKph.toStringAsFixed(0)} किलोमीटर प्रति घंटा, ${bf.lengthLabel} लेंथ ${bf.lineLabel}, '
            '${bf.swingDeg.abs().toStringAsFixed(1)} डिग्री स्विंग।'
            '${warning != null ? " चेतावनी: साइड बेंड ${warning.measuredValue.toStringAsFixed(0)} डिग्री तक गया, रीढ़ सीधी रखें।" : " बढ़िया एक्शन!"}',
      AppLanguage.hinglish =>
        '${bf.speedKph.toStringAsFixed(0)} km/h, ${bf.lengthLabel} length ${bf.lineLabel}, '
            '${bf.swingDeg.abs().toStringAsFixed(1)} degree $swingDir.'
            '${warning != null ? " Warning: side-bend ${warning.measuredValue.toStringAsFixed(0)} degree pahunch gaya — trunk upright rakho!" : " Clean action, mast rhythm!"}',
    };
  }

  /// Sends a coaching query to Gemini if online & API key configured;
  /// otherwise seamlessly falls back to the Offline Deterministic Edge Coach.
  Future<CoachReply> askCoach({
    required String userQuestion,
    required AppLanguage language,
    required String playerProfileSummary,
    required String recentSessionsSummary,
    required UnifiedDeliveryTelemetry? currentDelivery,
    bool forceOffline = false,
  }) async {
    final key = apiKey?.trim() ?? '';
    if (!forceOffline && key.isNotEmpty) {
      try {
        final systemPrompt = buildSystemPrompt(
          language: language,
          playerProfileSummary: playerProfileSummary,
          currentDelivery: currentDelivery,
          recentSessionsSummary: recentSessionsSummary,
        );
        final uri = Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/$defaultModel:generateContent?key=$key',
        );
        final resp = await _client
            .post(
              uri,
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                'systemInstruction': {
                  'parts': [
                    {'text': systemPrompt},
                  ],
                },
                'contents': [
                  {
                    'role': 'user',
                    'parts': [
                      {'text': userQuestion},
                    ],
                  },
                ],
                'generationConfig': {'temperature': 0.35, 'maxOutputTokens': 550},
              }),
            )
            .timeout(const Duration(seconds: 12));

        if (resp.statusCode == 200) {
          final json = jsonDecode(resp.body) as Map<String, dynamic>;
          final candidates = json['candidates'] as List<dynamic>?;
          final text = candidates?.firstOrNull?['content']?['parts']
              ?.firstOrNull?['text'] as String?;
          if (text != null && text.trim().isNotEmpty) {
            return GeminiCoachReply(text.trim());
          }
        }
      } catch (_) {
        // Automatic seamless fallback to offline deterministic coach.
      }
    }

    return OfflineCoachReply(
      _offlineAnswer(
        question: userQuestion,
        language: language,
        delivery: currentDelivery,
      ),
    );
  }

  String _offlineAnswer({
    required String question,
    required AppLanguage language,
    required UnifiedDeliveryTelemetry? delivery,
  }) {
    final q = question.toLowerCase();
    if (delivery == null) {
      return switch (language) {
        AppLanguage.hindi =>
          'ऑफ़लाइन एज कोच तैयार है। पहले एक डिलीवरी रिकॉर्ड या चुनें ताकि सटीक टेलीमेट्री से सुझाव मिल सकें।',
        AppLanguage.hinglish =>
          'Offline Edge Coach ready hai! Koi delivery select ya record karo taaki exact telemetry pe coaching de sakoon.',
        AppLanguage.english =>
          'Offline Edge Coach is ready. Record or select a delivery so I can ground every recommendation in your telemetry.',
      };
    }

    if (q.contains('7-day') || q.contains('plan') || q.contains('week')) {
      return switch (language) {
        AppLanguage.hinglish =>
          '7-Day Plan (aapke telemetry pe based):\n'
              '• Day 1: Upright Trunk Wall Hold (3×10) + Side-on Target Drill\n'
              '• Day 2: Braced Front-Knee Landing + 24 Balls Good Length\n'
              '• Day 3: Recovery Mobility (Thoracic Open-Books, Hip 90/90)\n'
              '• Day 4: Bat Timing Tee Drill (target >88% efficiency)\n'
              '• Day 5: McGrath Metronome Challenge (6/6 corridor)\n'
              '• Day 6: Match Sim DRS + Power-Hitting Wagon Zones\n'
              '• Day 7: Rest & Spine Load Review (${delivery.pose.lateralTrunkFlexionDeg.toStringAsFixed(1)}° peak)',
        AppLanguage.hindi =>
          '7-दिन का प्रशिक्षण प्लान:\n'
              '• दिन 1: वॉल ट्रंक होल्ड (3×10) + साइड-ऑन लक्ष्य अभ्यास\n'
              '• दिन 2: फ्रंट नी ब्रेसिंग + 24 गुड लेंथ गेंदें\n'
              '• दिन 3: मोबिलिटी और रिकवरी\n'
              '• दिन 4: बैट टाइमिंग टी ड्रिल (>88% एफिशिएंसी लक्ष्य)\n'
              '• दिन 5: मैक्ग्रा मेट्रोनोम चैलेंज (6/6)\n'
              '• दिन 6: मैच सिमुलेशन DRS अभ्यास\n'
              '• दिन 7: आराम और स्पाइन लोड समीक्षा (${delivery.pose.lateralTrunkFlexionDeg.toStringAsFixed(1)}°)',
        AppLanguage.english =>
          '7-Day Telemetry-Grounded Plan:\n'
              '• Day 1: Upright Trunk Wall Hold (3×10) & side-on target groove\n'
              '• Day 2: Braced Front-Knee landings + 24 good-length balls\n'
              '• Day 3: Thoracic & Hip 90/90 mobility recovery\n'
              '• Day 4: Delayed-downswing tee drills (target >88% efficiency)\n'
              '• Day 5: McGrath’s Metronome skill challenge (6 consecutive)\n'
              '• Day 6: Match simulation with DRS & wagon-wheel targeting\n'
              '• Day 7: Rest & Spine Load check (current peak ${delivery.pose.lateralTrunkFlexionDeg.toStringAsFixed(1)}°)',
      };
    }

    final topDrill = delivery.prescriptions.firstOrNull;
    final bf = delivery.ballFlight;
    final bat = delivery.batKinematics;
    final pose = delivery.pose;

    final baseMetrics =
        'Speed ${bf.speedKph.toStringAsFixed(1)} km/h | '
        'Length: ${bf.lengthLabel} (${bf.lineLabel}) | '
        'Side-bend: ${pose.lateralTrunkFlexionDeg.toStringAsFixed(1)}° | '
        'Front knee: ${pose.frontKneeFlexionDeg.toStringAsFixed(1)}° | '
        'Bat efficiency: ${bat.efficiencyPct.toStringAsFixed(0)}% '
        '(${bat.impactBatSpeedKph.toStringAsFixed(0)}/${bat.maxBatSpeedKph.toStringAsFixed(0)} km/h)';

    if (topDrill == null) {
      return '$baseMetrics\n\nAll biomechanical metrics are inside safe target zones. Keep repeating the same rhythm!';
    }

    return switch (language) {
      AppLanguage.hindi =>
        '📊 डेटा: $baseMetrics\n\n'
            '• **मूल कारण (Root Cause):** ${topDrill.rootCause}\n'
            '• **मैच परिणाम (Consequence):** ${topDrill.consequence}\n'
            '• **सुधार ड्रिल (Drill):** ${topDrill.drillName} (${topDrill.sets} सेट × ${topDrill.reps} रेप्स)',
      AppLanguage.hinglish =>
        '📊 Telemetry: $baseMetrics\n\n'
            '• **Root Cause:** ${topDrill.rootCause}\n'
            '• **Match Consequence:** ${topDrill.consequence}\n'
            '• **Specific Drill:** ${topDrill.drillName} (${topDrill.sets} sets × ${topDrill.reps} reps)',
      AppLanguage.english =>
        '📊 Telemetry: $baseMetrics\n\n'
            '• **Root Cause:** ${topDrill.rootCause}\n'
            '• **Match Consequence:** ${topDrill.consequence}\n'
            '• **Specific Drill:** ${topDrill.drillName} (${topDrill.sets} sets × ${topDrill.reps} reps)',
    };
  }
}
