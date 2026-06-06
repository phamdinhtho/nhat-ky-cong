import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../features/attendance/domain/entities/attendance.dart';
import '../utils/date_utils.dart';

class ReportService {
  Future<void> exportAttendancePdf(
    List<Attendance> records,
    String title,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (ctx) => [
          pw.Header(level: 0, child: pw.Text(title)),
          pw.SizedBox(height: 12),
          _buildSummary(records),
          pw.SizedBox(height: 16),
          _buildTable(records),
        ],
      ),
    );

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/attendance_report.pdf');
    await file.writeAsBytes(await pdf.save());

    await Share.shareXFiles([XFile(file.path)], text: title);
  }

  pw.Widget _buildSummary(List<Attendance> records) {
    final total = records.fold(Duration.zero, (s, r) => s + r.workingDuration);
    final present = records.where((r) => r.status == AttendanceStatus.present).length;
    final late = records.where((r) => r.status == AttendanceStatus.late).length;

    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _summaryItem('Tổng ngày', '${records.length}'),
          _summaryItem('Đúng giờ', '$present'),
          _summaryItem('Đi trễ', '$late'),
          _summaryItem('Tổng giờ', AppDateUtils.formatHoursMinutes(total)),
        ],
      ),
    );
  }

  pw.Widget _summaryItem(String label, String value) => pw.Column(
        children: [
          pw.Text(value,
              style: pw.TextStyle(
                  fontSize: 16, fontWeight: pw.FontWeight.bold)),
          pw.Text(label, style: const pw.TextStyle(fontSize: 10)),
        ],
      );

  pw.Widget _buildTable(List<Attendance> records) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300),
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.grey200),
          children: [
            _cell('Ngày', bold: true),
            _cell('Check-in', bold: true),
            _cell('Check-out', bold: true),
            _cell('Giờ làm', bold: true),
            _cell('Trạng thái', bold: true),
          ],
        ),
        ...records.map((r) => pw.TableRow(children: [
              _cell(AppDateUtils.formatShortDate(r.checkInTime)),
              _cell(AppDateUtils.formatTime(r.checkInTime)),
              _cell(r.checkOutTime != null
                  ? AppDateUtils.formatTime(r.checkOutTime!)
                  : '--'),
              _cell(AppDateUtils.formatHoursMinutes(r.workingDuration)),
              _cell(r.status.label),
            ])),
      ],
    );
  }

  pw.Widget _cell(String text, {bool bold = false}) => pw.Padding(
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(
          text,
          style: bold
              ? pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)
              : const pw.TextStyle(fontSize: 9),
        ),
      );
}
