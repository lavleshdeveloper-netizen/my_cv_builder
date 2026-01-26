import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import '../utils/shared_prefs.dart'; // Make sure to import your shared prefs

// PDF Generation Function (should be in your pdf_utils.dart or here)
Future<Uint8List> generatePdf(
  final PdfPageFormat format, {
  required PdfColor primaryColor,
}) async {
  final doc = pw.Document();
  final materialIcons = await PdfGoogleFonts.materialIcons();
  await StoredData.getData();

  // Get all data from shared preferences
  String? name = StoredData.name;
  String? address = StoredData.address;
  String? mobileNo = StoredData.number;
  String? email = StoredData.email;
  String? degree = StoredData.degree;
  String? degreeMarks = StoredData.degreeMarks;
  String? degreePassingYear = StoredData.degreePassingYear;
  String? twelfthMarks = StoredData.twelfthMarks;
  String? twelfthPassingYear = StoredData.twelfthPassingYear;
  String? highSchoolMarks = StoredData.highSchoolMarks;
  String? highSchoolPassingYear = StoredData.highSchoolPassingYear;
  String? companyName = StoredData.companyName;
  String? jobTitle = StoredData.jobTitle;
  String? startDate = StoredData.startDate;
  String? endDate = StoredData.endDate;
  String? details = StoredData.details;
  String? skills = StoredData.skills;
  String? objective = StoredData.objective;

  // Define colors and styles
  // final accentColor = PdfColors.grey.shade(800);
  // final lightGrey = PdfColors.grey.shade(300);

  doc.addPage(
    pw.MultiPage(
      pageTheme: await _myPageTheme(format),
      build: (final context) => [
        // Header Section with colored background
        _buildHeader(
          name: name,
          email: email,
          mobileNo: mobileNo,
          address: address,
          primaryColor: primaryColor,
          materialIcons: materialIcons,
        ),

        pw.SizedBox(height: 25),

        // Two Column Layout
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Left Column (60% width)
            pw.Expanded(
              flex: 6,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  if (objective != null && objective.isNotEmpty)
                    _buildSection(
                      title: 'Career Objective',
                      content: objective,
                      primaryColor: primaryColor,
                    ),

                  if (_hasEducationData(
                    degree,
                    degreeMarks,
                    degreePassingYear,
                    twelfthMarks,
                    twelfthPassingYear,
                    highSchoolMarks,
                    highSchoolPassingYear,
                  ))
                    _buildEducationSection(
                      degree: degree,
                      degreeMarks: degreeMarks,
                      degreePassingYear: degreePassingYear,
                      twelfthMarks: twelfthMarks,
                      twelfthPassingYear: twelfthPassingYear,
                      highSchoolMarks: highSchoolMarks,
                      highSchoolPassingYear: highSchoolPassingYear,
                      primaryColor: primaryColor,
                    ),

                  if (companyName != null && companyName.isNotEmpty)
                    _buildExperienceSection(
                      companyName: companyName,
                      jobTitle: jobTitle,
                      startDate: startDate,
                      endDate: endDate,
                      details: details,
                      primaryColor: primaryColor,
                    ),
                ],
              ),
            ),

            pw.SizedBox(width: 25),

            // Right Column (40% width)
            pw.Expanded(
              flex: 4,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  if (skills != null && skills.isNotEmpty)
                    _buildSkillsSection(
                      skills: skills,
                      primaryColor: primaryColor,
                      // lightGrey: lightGrey,
                    ),

                  _buildPersonalDetailsSection(
                    email: email,
                    mobileNo: mobileNo,
                    address: address,
                    primaryColor: primaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
  return doc.save();
}

pw.Container _buildHeader({
  required String? name,
  required String? email,
  required String? mobileNo,
  required String? address,
  required PdfColor primaryColor,
  required pw.Font materialIcons,
}) {
  return pw.Container(
    width: double.infinity,
    padding: const pw.EdgeInsets.all(25),
    decoration: pw.BoxDecoration(
      color: primaryColor,
      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
    ),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Text(
          name ?? 'Your Name',
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(width: 80, height: 3, color: PdfColors.white),
        pw.SizedBox(height: 15),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
          children: [
            if (email != null && email.isNotEmpty)
              _buildHeaderItem(
                materialIcons: materialIcons,
                icon: 0xe158, // Correct email icon
                text: email,
              ),
            if (mobileNo != null && mobileNo.isNotEmpty)
              _buildHeaderItem(
                materialIcons: materialIcons,
                icon: 0xe0b0, // Correct phone icon
                text: mobileNo,
              ),
          ],
        ),
        if (address != null && address.isNotEmpty) ...[
          pw.SizedBox(height: 8),
          _buildHeaderItem(
            materialIcons: materialIcons,
            icon: 0xe55f, // Correct location icon
            text: address,
          ),
        ],
      ],
    ),
  );
}

pw.Row _buildHeaderItem({
  required int icon,
  required String text,
  required pw.Font materialIcons,
}) {
  return pw.Row(
    mainAxisSize: pw.MainAxisSize.min,
    children: [
      pw.Text(
        String.fromCharCode(icon),
        style: pw.TextStyle(
          font: materialIcons,
          fontSize: 12,
          color: PdfColors.white,
        ),
      ),
      pw.SizedBox(width: 6),
      pw.Text(
        text,
        style: const pw.TextStyle(fontSize: 10, color: PdfColors.white),
      ),
    ],
  );
}

// Section Widget
pw.Container _buildSection({
  required String title,
  required String content,
  required PdfColor primaryColor,
}) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 20),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
            color: primaryColor,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(width: 50, height: 2, color: primaryColor),
        pw.SizedBox(height: 12),
        pw.Text(
          content,
          style: const pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey800,
            height: 1.4,
          ),
          textAlign: pw.TextAlign.justify,
        ),
      ],
    ),
  );
}

// Skills Section
pw.Container _buildSkillsSection({
  required String skills,
  required PdfColor primaryColor,
  // required PdfColor lightGrey,
}) {
  final skillList = skills
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 20),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Skills',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
            color: primaryColor,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(width: 50, height: 2, color: primaryColor),
        pw.SizedBox(height: 12),
        pw.Wrap(
          spacing: 8,
          runSpacing: 8,
          children: skillList
              .map(
                (skill) => pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: pw.BoxDecoration(
                    color: primaryColor,
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(15),
                    ),
                  ),
                  child: pw.Text(
                    skill,
                    style: pw.TextStyle(
                      color: PdfColors.white,
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    ),
  );
}

// Education Section
pw.Container _buildEducationSection({
  required String? degree,
  required String? degreeMarks,
  required String? degreePassingYear,
  required String? twelfthMarks,
  required String? twelfthPassingYear,
  required String? highSchoolMarks,
  required String? highSchoolPassingYear,
  required PdfColor primaryColor,
}) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 20),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Education',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
            color: primaryColor,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(width: 50, height: 2, color: primaryColor),
        pw.SizedBox(height: 15),

        if (degree != null && degree.isNotEmpty)
          _buildEducationItem(
            title: degree,
            subtitle: 'Graduation',
            marks: degreeMarks,
            year: degreePassingYear,
            isLast:
                (twelfthMarks == null || twelfthMarks.isEmpty) &&
                (highSchoolMarks == null || highSchoolMarks.isEmpty),
          ),

        if (twelfthMarks != null && twelfthMarks.isNotEmpty)
          _buildEducationItem(
            title: 'Intermediate',
            subtitle: '12th Grade',
            marks: twelfthMarks,
            year: twelfthPassingYear,
            isLast: highSchoolMarks == null || highSchoolMarks.isEmpty,
          ),

        if (highSchoolMarks != null && highSchoolMarks.isNotEmpty)
          _buildEducationItem(
            title: 'High School',
            subtitle: '10th Grade',
            marks: highSchoolMarks,
            year: highSchoolPassingYear,
            isLast: true,
          ),
      ],
    ),
  );
}

pw.Container _buildEducationItem({
  required String title,
  required String subtitle,
  required String? marks,
  required String? year,
  required bool isLast,
}) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 12),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.grey800,
          ),
        ),
        pw.Text(
          subtitle,
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
        ),
        pw.SizedBox(height: 4),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            if (marks != null && marks.isNotEmpty)
              pw.Text(
                'Marks: $marks%',
                style: const pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey700,
                ),
              ),
            if (year != null && year.isNotEmpty)
              pw.Text(
                'Year: $year',
                style: const pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey700,
                ),
              ),
          ],
        ),
        if (!isLast) ...[
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, thickness: 0.5, color: PdfColors.grey300),
          pw.SizedBox(height: 8),
        ],
      ],
    ),
  );
}

// Experience Section
pw.Container _buildExperienceSection({
  required String? companyName,
  required String? jobTitle,
  required String? startDate,
  required String? endDate,
  required String? details,
  required PdfColor primaryColor,
}) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 20),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Work Experience',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
            color: primaryColor,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(width: 50, height: 2, color: primaryColor),
        pw.SizedBox(height: 15),

        pw.Container(
          padding: const pw.EdgeInsets.all(15),
          decoration: pw.BoxDecoration(
            // color: PdfColors.grey.shade(50),
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
            border: pw.Border.all(color: PdfColors.grey.shade(300), width: 1),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              if (companyName != null && companyName.isNotEmpty)
                pw.Text(
                  companyName,
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey800,
                  ),
                ),

              if (jobTitle != null && jobTitle.isNotEmpty)
                pw.Text(
                  jobTitle,
                  style: pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey700,
                    fontStyle: pw.FontStyle.italic,
                  ),
                ),

              if (startDate != null && startDate.isNotEmpty) ...[
                pw.SizedBox(height: 8),
                pw.Row(
                  children: [
                    pw.Text(
                      'From: ',
                      style: pw.TextStyle(
                        fontSize: 9,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.grey600,
                      ),
                    ),
                    pw.Text(
                      startDate,
                      style: const pw.TextStyle(
                        fontSize: 9,
                        color: PdfColors.grey600,
                      ),
                    ),
                    if (endDate != null && endDate.isNotEmpty) ...[
                      pw.SizedBox(width: 15),
                      pw.Text(
                        'To: ',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.grey600,
                        ),
                      ),
                      pw.Text(
                        endDate,
                        style: const pw.TextStyle(
                          fontSize: 9,
                          color: PdfColors.grey600,
                        ),
                      ),
                    ],
                  ],
                ),
              ],

              if (details != null && details.isNotEmpty) ...[
                pw.SizedBox(height: 10),
                pw.Container(
                  width: double.infinity,
                  height: 1,
                  // color: PdfColors.grey.shade(300),
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  'Responsibilities:',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey700,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  details,
                  style: const pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.grey600,
                    height: 1.4,
                  ),
                  textAlign: pw.TextAlign.justify,
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

//928630688
// Personal Details Section
pw.Container _buildPersonalDetailsSection({
  required String? email,
  required String? mobileNo,
  required String? address,
  required PdfColor primaryColor,
}) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 20),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Personal Details',
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
            color: primaryColor,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(width: 50, height: 2, color: primaryColor),
        pw.SizedBox(height: 12),

        pw.Container(
          padding: const pw.EdgeInsets.all(15),
          decoration: pw.BoxDecoration(
            // color: PdfColors.grey,
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
            border: pw.Border.all(color: PdfColors.grey.shade(300), width: 1),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              if (email != null && email.isNotEmpty)
                _buildDetailItem('Email', email),
              if (mobileNo != null && mobileNo.isNotEmpty)
                _buildDetailItem('Mobile', mobileNo),
              if (address != null && address.isNotEmpty)
                _buildDetailItem('Address', address),
            ],
          ),
        ),
      ],
    ),
  );
}

pw.Container _buildDetailItem(String label, String value) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(
            fontSize: 9,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.grey600,
          ),
        ),
        pw.Text(
          value,
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
      ],
    ),
  );
}

// Utility function to check if education data exists
bool _hasEducationData(
  String? degree,
  String? degreeMarks,
  String? degreePassingYear,
  String? twelfthMarks,
  String? twelfthPassingYear,
  String? highSchoolMarks,
  String? highSchoolPassingYear,
) {
  return (degree != null && degree.isNotEmpty) ||
      (degreeMarks != null && degreeMarks.isNotEmpty) ||
      (degreePassingYear != null && degreePassingYear.isNotEmpty) ||
      (twelfthMarks != null && twelfthMarks.isNotEmpty) ||
      (twelfthPassingYear != null && twelfthPassingYear.isNotEmpty) ||
      (highSchoolMarks != null && highSchoolMarks.isNotEmpty) ||
      (highSchoolPassingYear != null && highSchoolPassingYear.isNotEmpty);
}

// Improved Page Theme
Future<pw.PageTheme> _myPageTheme(PdfPageFormat format) async {
  return pw.PageTheme(
    margin: const pw.EdgeInsets.all(2 * PdfPageFormat.cm),
    textDirection: pw.TextDirection.ltr,
    orientation: pw.PageOrientation.portrait,
    theme: pw.ThemeData.withFont(
      // base: await pw.Font.pdfGoogleFonts('Open Sans'),
      // bold: await pw.Font.pdfGoogleFonts('Open Sans', fontWeight: 700),
    ),
  );
}

// Keep your existing utility functions
Future<void> saveAsFile(
  BuildContext context,
  LayoutCallback build,
  PdfPageFormat pageFormat,
) async {
  // Your existing saveAsFile implementation
}

void showPrintedToast(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Document printed successfully')),
  );
}

void showSharedToast(BuildContext context) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(const SnackBar(content: Text('Document shared successfully')));
}
