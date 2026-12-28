import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/providers/app_providers.dart';
import '../../core/services/multi_angle_sync_service.dart';
import '../../core/theme/app_theme.dart';

/// Screen 5: 2-Phone Multi-Angle QR & 6-Character Pairing Screen.
class MultiAnglePairingScreen extends ConsumerStatefulWidget {
  const MultiAnglePairingScreen({super.key});

  @override
  ConsumerState<MultiAnglePairingScreen> createState() =>
      _MultiAnglePairingScreenState();
}

class _MultiAnglePairingScreenState
    extends ConsumerState<MultiAnglePairingScreen> {
  final _codeCtrl = TextEditingController();
  String? _statusMsg;

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sync = ref.watch(multiAngleSyncProvider);
    final latest = ref.watch(selectedDeliveryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Multi-Angle Live Sync')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ProCard(
            child: Column(
              children: [
                const Text(
                  'Pair Camera A (Behind Bowler) + Camera B (Side-On)',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: QrImageView(
                    data: sync.qrPayload,
                    size: 168,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  sync.sessionCode,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 6,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('Camera A'),
                      selected: sync.role == PairingRole.cameraABehindBowler,
                      onSelected: (_) => setState(() => sync.role = PairingRole.cameraABehindBowler),
                    ),
                    ChoiceChip(
                      label: const Text('Camera B'),
                      selected: sync.role == PairingRole.cameraBSideOn,
                      onSelected: (_) => setState(() => sync.role = PairingRole.cameraBSideOn),
                    ),
                    ChoiceChip(
                      label: const Text('Viewer'),
                      selected: sync.role == PairingRole.viewerDisplay,
                      onSelected: (_) => setState(() => sync.role = PairingRole.viewerDisplay),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => setState(sync.regenerateCode),
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('Regenerate 6-Code'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Join via 6-Character Session Code', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _codeCtrl,
                        textCapitalization: TextCapitalization.characters,
                        maxLength: 6,
                        decoration: const InputDecoration(
                          hintText: 'e.g. CRK84X',
                          counterText: '',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        final ok = sync.joinWithCode(_codeCtrl.text);
                        setState(() {
                          _statusMsg = ok
                              ? 'Paired successfully to ${sync.sessionCode}'
                              : 'Enter a valid 6-character code.';
                        });
                      },
                      child: const Text('Pair'),
                    ),
                  ],
                ),
                if (_statusMsg != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _statusMsg!,
                    style: TextStyle(
                      fontSize: 12,
                      color: sync.isPaired ? AppColors.primary : AppColors.danger,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Synced Latest Ball Card
          if (latest != null)
            ProCard(
              borderColor: AppColors.secondary.withValues(alpha: 0.45),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.sync, color: AppColors.secondary, size: 18),
                      SizedBox(width: 6),
                      Text('Live Synced Ball Feed', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${latest.deliveryId} • ${latest.ballFlight.speedKph.toStringAsFixed(1)} km/h • '
                    '${latest.ballFlight.lengthLabel} / ${latest.ballFlight.lineLabel}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'DRS: ${latest.ballFlight.drs.pitching.label} • ${latest.ballFlight.drs.impact.label} • ${latest.ballFlight.drs.wickets.label}',
                    style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
