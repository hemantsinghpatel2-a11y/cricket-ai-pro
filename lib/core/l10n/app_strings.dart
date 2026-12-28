import '../models/enums.dart';

/// Multilingual strings for English, Hindi, and Hinglish.
class AppStrings {
  AppStrings(this.language);
  final AppLanguage language;

  String _pick(String en, String hi, String hinglish) => switch (language) {
        AppLanguage.english => en,
        AppLanguage.hindi => hi,
        AppLanguage.hinglish => hinglish,
      };

  String get appName => 'CricketAI Pro';
  String get dashboardTitle => _pick('Command Center', 'कमांड सेंटर', 'Command Center');
  String get quickStart => _pick('Quick Start', 'तुरंत शुरू करें', 'Quick Start');
  String get fullTracking => _pick('Full Net Tracking', 'फुल नेट ट्रैकिंग', 'Full Net Tracking');
  String get batOnly => _pick('Batting-Only', 'बैटिंग-ओनली', 'Batting-Only');
  String get sideOnSpine => _pick('Side-On Spine Load', 'साइड-ऑन स्पाइन लोड', 'Side-On Spine Load');
  String get matchDrs => _pick('Match & DRS', 'मैच और DRS', 'Match & DRS');
  String get weeklyWorkload => _pick('Weekly Workload', 'साप्ताहिक लोड', 'Weekly Workload');
  String get streakLabel => _pick('Day Streak', 'दिन स्ट्रीक', 'Day Streak');
  String get clinicalAlerts => _pick('Clinical Alerts', 'क्लिनिकल अलर्ट', 'Clinical Alerts');
  String get aiCoach => _pick('AI Coach', 'AI कोच', 'AI Coach');
  String get askCoachHint => _pick(
        'Ask about pace, spine bend, bat speed, or 7-day plan...',
        'गति, स्पाइन बेंड, बैट स्पीड या 7-दिन का प्लान पूछें...',
        'Pace, spine bend, bat speed ya 7-day plan pucho...',
      );
  String get analytics => _pick('Analytics', 'एनालिटिक्स', 'Analytics');
  String get record => _pick('Capture', 'रिकॉर्ड', 'Capture');
  String get challenges => _pick('Skills', 'चैलेंज', 'Skills');
  String get academy => _pick('Academy', 'अकादमी', 'Academy');
  String get home => _pick('Home', 'होम', 'Home');
  String get offlineModeBadge => _pick('Offline Edge AI Ready', 'ऑफ़लाइन एज AI तैयार', 'Offline Edge AI Ready');
  String get ephemeralPrivacy => _pick(
        'Ephemeral RAM-Only Privacy',
        'RAM-ओनली प्राइवेसी',
        'Ephemeral RAM-Only Privacy',
      );
  String get startSession => _pick('Start Session', 'सत्र शुरू करें', 'Session Shuru Karein');
  String get calibrationTitle => _pick('AR Camera Setup', 'AR कैमरा सेटअप', 'AR Camera Setup');
  String get replayTitle => _pick('Replay & Telestrator', 'रीप्ले और टेलीस्ट्रेटर', 'Replay & Telestrator');
  String get batStudioTitle => _pick('360° Bat Studio', '360° बैट स्टूडियो', '360° Bat Studio');
  String get hardwareHub => _pick('Hardware Hub', 'हार्डवेयर हब', 'Hardware Hub');
  String get exportPdf => _pick('Export PDF', 'PDF डाउनलोड', 'Export PDF');
  String get shareWhatsapp => _pick('WhatsApp Share', 'WhatsApp शेयर', 'WhatsApp Share');
  String get voiceCoachOn => _pick('Voice Coach ON', 'वॉइस कोच चालू', 'Voice Coach ON');
  String get voiceCoachOff => _pick('Voice Coach OFF', 'वॉइस कोच बंद', 'Voice Coach OFF');
  String get continueBtn => _pick('Continue', 'आगे बढ़ें', 'Continue');
  String get setupProfile => _pick('Player Profile Setup', 'खिलाड़ी प्रोफ़ाइल सेटअप', 'Player Profile Setup');
}
