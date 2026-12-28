import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/models/enums.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Screen 9: Inbuilt Multilingual AI Coach (Chat + Hands-Free Voice Orb).
class AiCoachScreen extends ConsumerStatefulWidget {
  const AiCoachScreen({super.key});

  @override
  ConsumerState<AiCoachScreen> createState() => _AiCoachScreenState();
}

class _AiCoachScreenState extends ConsumerState<AiCoachScreen> {
  final _inputCtrl = TextEditingController();
  bool _sending = false;
  bool _listening = false;

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendPrompt(String prompt) async {
    final text = prompt.trim();
    if (text.isEmpty || _sending) return;
    _inputCtrl.clear();

    final chat = ref.read(coachChatProvider.notifier);
    final s = ref.read(appSettingsProvider);
    final del = ref.read(selectedDeliveryProvider);
    final deliveries = ref.read(deliveriesProvider);

    chat.addMessage(
      ChatMessage(
        id: 'u-${DateTime.now().millisecondsSinceEpoch}',
        isUser: true,
        text: text,
        timestamp: DateTime.now(),
      ),
    );
    setState(() => _sending = true);

    final reply = await ref.read(geminiCoachServiceProvider).askCoach(
          userQuestion: text,
          language: s.language,
          playerProfileSummary:
              '${s.playerName}, ${s.role.label}, ${s.bowlingArm.label} ${s.bowlingStyle.label}, ${s.ballType.label}',
          recentSessionsSummary:
              '${deliveries.length} deliveries analyzed in active session.',
          currentDelivery: del,
        );

    chat.addMessage(
      ChatMessage(
        id: 'a-${DateTime.now().millisecondsSinceEpoch}',
        isUser: false,
        text: reply.text,
        timestamp: DateTime.now(),
        sourceLabel: reply.sourceLabel,
      ),
    );

    if (s.voiceCoachEnabled) {
      await ref.read(voiceCoachLoopProvider).speak(
            reply.text.replaceAll('*', ''),
            s.language,
          );
    }

    if (mounted) setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(appSettingsProvider);
    final t = AppStrings(s.language);
    final messages = ref.watch(coachChatProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.aiCoach),
        actions: [
          PopupMenuButton<AppLanguage>(
            initialValue: s.language,
            tooltip: 'Coach Language',
            icon: const Icon(Icons.translate, color: AppColors.secondary),
            onSelected: (lang) =>
                ref.read(appSettingsProvider.notifier).setLanguage(lang),
            itemBuilder: (_) => AppLanguage.values
                .map((l) => PopupMenuItem(value: l, child: Text(l.label)))
                .toList(),
          ),
          IconButton(
            tooltip: 'Toggle TTS Voice Readout',
            onPressed: () =>
                ref.read(appSettingsProvider.notifier).toggleVoiceCoach(),
            icon: Icon(
              s.voiceCoachEnabled ? Icons.volume_up : Icons.volume_off,
              color: s.voiceCoachEnabled ? AppColors.primary : AppColors.textMuted,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Quick Coaching Prompt Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                'Fix my lumbar side-bend',
                'Why is my bat efficiency dropping?',
                'Build a 7-day plan',
                'Compare pace & swing',
              ]
                  .map(
                    (p) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(p, style: const TextStyle(fontSize: 11.5)),
                        onPressed: () => _sendPrompt(p),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          // Chat Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final m = messages[i];
                return Align(
                  alignment:
                      m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.82,
                    ),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: m.isUser
                          ? AppColors.primary.withValues(alpha: 0.16)
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: m.isUser
                            ? AppColors.primary.withValues(alpha: 0.5)
                            : AppColors.border,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!m.isUser && m.sourceLabel != null) ...[
                          Text(
                            m.sourceLabel!,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                        ],
                        Text(m.text, style: const TextStyle(fontSize: 13, height: 1.38)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Input + Hands-Free Voice Orb
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      if (_listening) {
                        await ref.read(voiceCoachLoopProvider).stopListening();
                        setState(() => _listening = false);
                      } else {
                        setState(() => _listening = true);
                        final ok = await ref
                            .read(voiceCoachLoopProvider)
                            .listenOnce(
                              language: s.language,
                              onResult: (words) {
                                setState(() => _listening = false);
                                _sendPrompt(words);
                              },
                            );
                        if (!ok && mounted) {
                          setState(() => _listening = false);
                          _sendPrompt('Fix my lumbar side-bend');
                        }
                      }
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _listening
                            ? AppColors.danger
                            : AppColors.secondary.withValues(alpha: 0.2),
                        border: Border.all(
                          color: _listening ? AppColors.danger : AppColors.secondary,
                        ),
                      ),
                      child: Icon(
                        _listening ? Icons.graphic_eq : Icons.mic,
                        color: _listening ? Colors.white : AppColors.secondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      onSubmitted: _sendPrompt,
                      decoration: InputDecoration(
                        hintText: t.askCoachHint,
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sending ? null : () => _sendPrompt(_inputCtrl.text),
                    icon: _sending
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
