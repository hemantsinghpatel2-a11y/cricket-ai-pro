import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/academy_api_contract.dart';
import '../../core/theme/app_theme.dart';

/// Screen 12: Academy Hub, Pooled Credits, Secure Gemini API Key, Subscription Plans, Privacy & Data Wipe.
class AcademySettingsScreen extends ConsumerStatefulWidget {
  const AcademySettingsScreen({super.key});

  @override
  ConsumerState<AcademySettingsScreen> createState() =>
      _AcademySettingsScreenState();
}

class _AcademySettingsScreenState extends ConsumerState<AcademySettingsScreen> {
  final _keyCtrl = TextEditingController();
  bool _obscureKey = true;
  bool _savingKey = false;

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveGeminiKey() async {
    setState(() => _savingKey = true);
    await ref.read(geminiApiKeyProvider.notifier).saveKey(_keyCtrl.text);
    _keyCtrl.clear();
    if (!mounted) return;
    setState(() => _savingKey = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gemini API Key saved securely on device. AI Coach updated!'),
      ),
    );
  }

  Future<void> _clearGeminiKey() async {
    await ref.read(geminiApiKeyProvider.notifier).clearKey();
    _keyCtrl.clear();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Stored Gemini API Key removed. Reverted to Offline Edge Coach.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);
    final activeKey = ref.watch(geminiApiKeyProvider);
    final keyNotifier = ref.read(geminiApiKeyProvider.notifier);
    final keyStatusLabel = keyNotifier.isFromSecureStorage
        ? 'DEVICE KEY'
        : keyNotifier.isFromBuildDefine
            ? 'BUILD KEY'
            : 'OFFLINE ONLY';
    final keyStatusColor = (activeKey != null && activeKey.isNotEmpty)
        ? AppColors.primary
        : AppColors.accent;

    return Scaffold(
      appBar: AppBar(title: const Text('Academy Hub & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Secure Gemini API Key Configuration (overrides --dart-define=GEMINI_API_KEY)
          ProCard(
            borderColor: AppColors.secondary.withValues(alpha: 0.45),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.vpn_key_outlined, color: AppColors.secondary, size: 18),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Inbuilt AI Coach — Gemini API Key',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                      ),
                    ),
                    StatusPill(label: keyStatusLabel, color: keyStatusColor),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Stored encrypted in Android Keystore / iOS Keychain via flutter_secure_storage. Overrides --dart-define=GEMINI_API_KEY without rebuilding the APK.',
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _keyCtrl,
                  obscureText: _obscureKey,
                  enableSuggestions: false,
                  autocorrect: false,
                  decoration: InputDecoration(
                    hintText: activeKey != null && activeKey.isNotEmpty
                        ? 'Key configured (enter new key to replace)'
                        : 'Paste AIza... Gemini API key',
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscureKey = !_obscureKey),
                      icon: Icon(
                        _obscureKey ? Icons.visibility : Icons.visibility_off,
                        size: 18,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _savingKey ? null : _saveGeminiKey,
                        icon: const Icon(Icons.lock_outline, size: 16),
                        label: Text(_savingKey ? 'Saving...' : 'Save Securely'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: activeKey == null ? null : _clearGeminiKey,
                      icon: const Icon(Icons.clear, size: 16),
                      label: const Text('Clear'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Pooled Academy Credit Tank
          ProCard(
            borderColor: AppColors.primary.withValues(alpha: 0.45),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Apex Pace & Batting Academy', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    StatusPill(label: 'GROWTH', color: AppColors.primary),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Pooled AI Clip Credit Tank: 6,580 / 10,000 remaining', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 6),
                const LinearProgressIndicator(
                  value: 0.658,
                  backgroundColor: AppColors.surfaceElevated,
                  valueColor: AlwaysStoppedAnimation(AppColors.primary),
                ),
                const SizedBox(height: 8),
                const Text('Active Roster: 22 / 30 members • Bulk PDF Export Ready', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Subscription Tiers
          const Text('Subscription & Academy Tiers', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 8),
          ...SubscriptionTier.values.map(
            (tier) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ProCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                borderColor: s.subscriptionTier == tier ? AppColors.primary : null,
                onTap: () => notifier.setTier(tier),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tier.label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                          Text(
                            tier.clipLimit < 0
                                ? 'Unlimited clips • Full Dual-AI & DRS'
                                : '${tier.clipLimit} clips pool / period',
                            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Text(tier.priceLabel, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.secondary)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Privacy Switch & Full Wipe
          ProCard(
            borderColor: AppColors.accent.withValues(alpha: 0.4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Privacy & Local Data Controls', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Ephemeral RAM-Only Mode', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Wipes raw video frames immediately after 33-point tensor extraction.', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  value: s.privacyMode == PrivacyMode.ephemeral,
                  activeThumbColor: AppColors.primary,
                  onChanged: (v) => notifier.setPrivacy(
                    v ? PrivacyMode.ephemeral : PrivacyMode.cloudSync,
                  ),
                ),
                const SizedBox(height: 6),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: const BorderSide(color: AppColors.danger),
                  ),
                  onPressed: () {
                    ref.read(deliveriesProvider.notifier).clearAll();
                    ref.read(coachChatProvider.notifier).clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Local telemetry & coach cache wiped.')),
                    );
                  },
                  icon: const Icon(Icons.delete_forever),
                  label: const Text('Full Local Data Wipe'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Companion Web Dashboard REST API Contract
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Companion Web Dashboard API', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                const SizedBox(height: 4),
                const Text('Base: ${AcademyApiContract.baseUrl}', style: TextStyle(fontSize: 11, color: AppColors.secondary)),
                const SizedBox(height: 8),
                ...AcademyApiContract.endpoints.entries.map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '${e.key} — ${e.value}',
                      style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary),
                    ),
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
