import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/services/ble_wearable_service.dart';
import '../../core/theme/app_theme.dart';

/// Screen 10: BLE Hardware Hub (Bat Handle Sensor + 200 Hz Wristband + Simulator).
class HardwareHubScreen extends ConsumerStatefulWidget {
  const HardwareHubScreen({super.key});

  @override
  ConsumerState<HardwareHubScreen> createState() => _HardwareHubScreenState();
}

class _HardwareHubScreenState extends ConsumerState<HardwareHubScreen> {
  StreamSubscription<Wristband200HzPacket>? _wSub;
  StreamSubscription<BatSensorPacket>? _bSub;
  final List<Wristband200HzPacket> _recentWristEvents = [];
  BatSensorPacket? _lastBatPacket;

  @override
  void initState() {
    super.initState();
    final ble = ref.read(bleWearableServiceProvider);
    _wSub = ble.wristbandPackets.listen((pkt) {
      if (!mounted) return;
      setState(() {
        _recentWristEvents.insert(0, pkt);
        if (_recentWristEvents.length > 8) _recentWristEvents.removeLast();
      });
    });
    _bSub = ble.batPackets.listen((pkt) {
      if (!mounted) return;
      setState(() => _lastBatPacket = pkt);
    });
  }

  @override
  void dispose() {
    _wSub?.cancel();
    _bSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ble = ref.watch(bleWearableServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('BLE Hardware Hub')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Explicit Developer-Only Simulator Toggle (OFF by default)
          ProCard(
            borderColor: ble.simulatorEnabled
                ? AppColors.accent
                : AppColors.border,
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Developer Toggle: BLE Hardware Simulator',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
              subtitle: const Text(
                'OFF by default. Enable only for testing sensor packet parsing without physical BLE hardware.',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              value: ble.simulatorEnabled,
              activeThumbColor: AppColors.accent,
              onChanged: (v) {
                setState(() => ble.setSimulator(v));
              },
            ),
          ),
          const SizedBox(height: 12),

          // Bat Handle IMU Card
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.sports_cricket, color: AppColors.primary),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('Bat Handle IMU (~25 g)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    ),
                    StatusPill(
                      label: ble.batConnected ? 'CONNECTED ${ble.batBatteryPct}%' : 'PHONE CV FALLBACK',
                      color: ble.batConnected ? AppColors.primary : AppColors.accent,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text('GATT: ${BleWearableService.batServiceUuid}', style: TextStyle(fontSize: 10, color: AppColors.textMuted)),
                if (_lastBatPacket != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Last Swing: ${_lastBatPacket!.impactBatSpeedKph} / ${_lastBatPacket!.maxBatSpeedKph} km/h • '
                    '${_lastBatPacket!.powerWatts.toStringAsFixed(0)} W • ${_lastBatPacket!.timeToImpactMs} ms',
                    style: const TextStyle(fontSize: 12, color: AppColors.secondary, fontWeight: FontWeight.w600),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 200 Hz Wristband Card
          ProCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.watch, color: AppColors.secondary),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('200 Hz Performance Wristband', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    ),
                    StatusPill(
                      label: ble.wristbandConnected ? 'PAIRED ${ble.wristbandBatteryPct}%' : 'OFFLINE',
                      color: ble.wristbandConnected ? AppColors.secondary : AppColors.textMuted,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Auto-splits shared nets (up to 6 bowlers), tags middling vs edges, and merges Gym S&C load.',
                  style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: ble.emitSimulatedShotAndDelivery,
                  icon: const Icon(Icons.sensors),
                  label: const Text('Emit Sample 200 Hz Burst'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const Text('Live Auto-Tagged Event Stream', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          const SizedBox(height: 8),
          if (_recentWristEvents.isEmpty)
            const ProCard(
              child: Text(
                'Waiting for IMU bursts… tap "Emit Sample 200 Hz Burst" above to test live auto-tagging.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            )
          else
            ..._recentWristEvents.map(
              (ev) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ProCard(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${ev.playerTag} • ${ev.eventType.replaceAll('_', ' ').toUpperCase()}',
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                            ),
                            Text(
                              '${ev.wristSpeedDps.toStringAsFixed(0)} deg/s • ${ev.peakGForce.toStringAsFixed(1)} g • ${ev.vibrationPeakHz.toStringAsFixed(0)} Hz',
                              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      StatusPill(
                        label: ev.contactLabel.toUpperCase(),
                        color: ev.contactLabel == 'middled'
                            ? AppColors.primary
                            : ev.contactLabel == 'edge'
                                ? AppColors.danger
                                : AppColors.accent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
