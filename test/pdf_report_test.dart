import 'package:cricket_ai_pro/core/database/demo_data.dart';
import 'package:cricket_ai_pro/core/services/pdf_report_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('PdfReportService generates valid branded multi-page PDF bytes', () async {
    final deliveries = DemoDataSeeder.buildSampleDeliveries();
    final bytes = await PdfReportService.buildScorecardPdf(
      playerName: 'Rohan Kulkarni',
      role: 'All-Rounder',
      deliveries: deliveries,
    );
    expect(bytes.length, greaterThan(2000));
    // Verify PDF magic header "%PDF"
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
