import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../models/unified_telemetry.dart';

/// Branded multi-page PDF scorecard exporter & 1-tap WhatsApp summary sharer.
abstract final class PdfReportService {
  static Future<Uint8List> buildScorecardPdf({
    required String playerName,
    required String role,
    required List<UnifiedDeliveryTelemetry> deliveries,
  }) async {
    final doc = pw.Document();
    final dateStr = DateFormat('dd MMM yyyy | HH:mm').format(DateTime.now());
    String ascii(String s) => s
        .replaceAll('—', '-')
        .replaceAll('–', '-')
        .replaceAll('•', '|')
        .replaceAll('→', '->')
        .replaceAll('×', 'x')
        .replaceAll('°', ' deg');

    final avgSpeed = deliveries.isEmpty
        ? 0.0
        : deliveries.map((d) => d.ballFlight.speedKph).reduce((a, b) => a + b) /
            deliveries.length;
    final maxSpeed = deliveries.isEmpty
        ? 0.0
        : deliveries
            .map((d) => d.ballFlight.speedKph)
            .reduce((a, b) => a > b ? a : b);
    final avgEff = deliveries.isEmpty
        ? 0.0
        : deliveries
                .map((d) => d.batKinematics.efficiencyPct)
                .reduce((a, b) => a + b) /
            deliveries.length;
    final alerts = deliveries.expand((d) => d.alerts).toList();
    final drills = deliveries.expand((d) => d.prescriptions).take(5).toList();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Container(
            padding: const pw.EdgeInsets.all(16),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromInt(0xFF0B0F14),
              borderRadius: pw.BorderRadius.circular(10),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'CRICKETAI PRO - PERFORMANCE SCORECARD',
                      style: pw.TextStyle(
                        color: PdfColor.fromInt(0xFF00E676),
                        fontSize: 15,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      ascii('$playerName  |  $role'),
                      style: const pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                pw.Text(
                  dateStr,
                  style: const pw.TextStyle(
                    color: PdfColors.grey400,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),
          pw.Row(
            children: [
              _kpiBox('Deliveries', '${deliveries.length}'),
              pw.SizedBox(width: 10),
              _kpiBox('Avg Speed', '${avgSpeed.toStringAsFixed(1)} km/h'),
              pw.SizedBox(width: 10),
              _kpiBox('Peak Speed', '${maxSpeed.toStringAsFixed(1)} km/h'),
              pw.SizedBox(width: 10),
              _kpiBox('Bat Efficiency', '${avgEff.toStringAsFixed(0)}%'),
            ],
          ),
          pw.SizedBox(height: 18),
          pw.Text(
            'Ball-by-Ball Telemetry Snapshot',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: ['ID', 'Speed', 'Length', 'Line', 'Swing', 'Side-Bend', 'Bat Eff'],
            data: deliveries
                .take(10)
                .map(
                  (d) => [
                    d.deliveryId,
                    '${d.ballFlight.speedKph.toStringAsFixed(1)} kph',
                    d.ballFlight.lengthLabel,
                    d.ballFlight.lineLabel,
                    '${d.ballFlight.swingDeg.toStringAsFixed(1)} deg',
                    '${d.pose.lateralTrunkFlexionDeg.toStringAsFixed(1)} deg',
                    '${d.batKinematics.efficiencyPct.toStringAsFixed(0)}%',
                  ],
                )
                .toList(),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
            cellStyle: const pw.TextStyle(fontSize: 8.5),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
          ),
          pw.SizedBox(height: 18),
          pw.Text(
            'Clinical Injury & Spine Alerts (${alerts.length})',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          if (alerts.isEmpty)
            pw.Text(
              'No high-risk spinal or front-knee alerts recorded in this session.',
              style: const pw.TextStyle(fontSize: 10, color: PdfColors.green700),
            )
          else
            ...alerts.take(4).map(
                  (a) => pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 6),
                    padding: const pw.EdgeInsets.all(8),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.red300),
                      borderRadius: pw.BorderRadius.circular(6),
                    ),
                    child: pw.Text(
                      ascii('[${a.severity.label}] ${a.alertType}: ${a.message}'),
                      style: const pw.TextStyle(fontSize: 9.5),
                    ),
                  ),
                ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Root-Cause Corrective Drills (Cause -> Consequence -> Drill)',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          ...drills.map(
            (dr) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 6),
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    ascii('${dr.drillName} (${dr.sets}x${dr.reps}) - ${dr.category}'),
                    style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text(
                    ascii('Cause: ${dr.rootCause}'),
                    style: const pw.TextStyle(fontSize: 8.5),
                  ),
                  pw.Text(
                    ascii('Consequence: ${dr.consequence}'),
                    style: const pw.TextStyle(fontSize: 8.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    return doc.save();
  }

  static pw.Widget _kpiBox(String label, String value) => pw.Expanded(
        child: pw.Container(
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey300),
            borderRadius: pw.BorderRadius.circular(6),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                label,
                style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                value,
                style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
              ),
            ],
          ),
        ),
      );

  static Future<void> previewOrPrintPdf({
    required String playerName,
    required String role,
    required List<UnifiedDeliveryTelemetry> deliveries,
  }) async {
    final bytes = await buildScorecardPdf(
      playerName: playerName,
      role: role,
      deliveries: deliveries,
    );
    await Printing.layoutPdf(
      onLayout: (_) async => bytes,
      name: 'CricketAI_Pro_Scorecard.pdf',
    );
  }

  static Future<void> shareWhatsAppSummary({
    required String playerName,
    required List<UnifiedDeliveryTelemetry> deliveries,
  }) async {
    final peak = deliveries.isEmpty
        ? 0.0
        : deliveries
            .map((d) => d.ballFlight.speedKph)
            .reduce((a, b) => a > b ? a : b);
    final avgEff = deliveries.isEmpty
        ? 0.0
        : deliveries
                .map((d) => d.batKinematics.efficiencyPct)
                .reduce((a, b) => a + b) /
            deliveries.length;
    final alertCount = deliveries.expand((d) => d.alerts).length;
    final text = '🏏 CricketAI Pro Session Summary — $playerName\n'
        '• Deliveries: ${deliveries.length}\n'
        '• Peak Speed: ${peak.toStringAsFixed(1)} km/h\n'
        '• Avg Bat Timing Efficiency: ${avgEff.toStringAsFixed(0)}%\n'
        '• Clinical Alerts: $alertCount\n'
        'Powered by CricketAI Pro Dual-AI Biomechanics';
    await SharePlus.instance.share(ShareParams(text: text));
  }
}
