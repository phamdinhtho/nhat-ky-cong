import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../features/attendance/domain/entities/attendance.dart';
import '../../features/timesheet/domain/entities/timesheet_entry.dart';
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

  // Phase 3 — Timesheet PDF for freelancers
  Future<void> exportTimesheetPdf(
    List<TimesheetEntry> entries,
    String title,
  ) async {
    final pdf = pw.Document();

    final byProject = <String, List<TimesheetEntry>>{};
    for (final e in entries) {
      byProject.putIfAbsent(e.projectName, () => []).add(e);
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (ctx) => [
          pw.Header(level: 0, child: pw.Text(title)),
          pw.SizedBox(height: 8),
          _buildTimesheetSummary(entries),
          pw.SizedBox(height: 16),
          ...byProject.entries.map((proj) => pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(proj.key,
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold, fontSize: 11)),
                  pw.SizedBox(height: 4),
                  _buildTimesheetTable(proj.value),
                  pw.SizedBox(height: 12),
                ],
              )),
        ],
      ),
    );

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/timesheet.pdf');
    await file.writeAsBytes(await pdf.save());
    await Share.shareXFiles([XFile(file.path)], text: title);
  }

  pw.Widget _buildTimesheetSummary(List<TimesheetEntry> entries) {
    final totalDuration =
        entries.fold(Duration.zero, (s, e) => s + e.duration);
    final totalEarnings = entries.fold(0.0, (s, e) => s + e.earnings);
    final projects = entries.map((e) => e.projectName).toSet().length;

    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _summaryItem('Dự án', '$projects'),
          _summaryItem(
              'Tổng giờ', AppDateUtils.formatHoursMinutes(totalDuration)),
          if (totalEarnings > 0)
            _summaryItem(
                'Thu nhập ước tính', '${totalEarnings.toStringAsFixed(0)} đ'),
        ],
      ),
    );
  }

  pw.Widget _buildTimesheetTable(List<TimesheetEntry> entries) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300),
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.grey200),
          children: [
            _cell('Ngày', bold: true),
            _cell('Mô tả', bold: true),
            _cell('Thời gian', bold: true),
            _cell('Giờ/Rate', bold: true),
          ],
        ),
        ...entries.map((e) => pw.TableRow(children: [
              _cell(AppDateUtils.formatShortDate(e.date)),
              _cell(e.description ?? '—'),
              _cell(AppDateUtils.formatHoursMinutes(e.duration)),
              _cell(e.hourlyRate != null
                  ? '${e.hourlyRate!.toStringAsFixed(0)} đ/h'
                  : '—'),
            ])),
      ],
    );
  }
}
