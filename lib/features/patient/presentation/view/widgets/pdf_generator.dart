import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../data/patient_model.dart';

class PdfGenerator {
  static Future<void> generatePatientPDF(PatientUpdateRequest patient) async {
    final pdf = pw.Document();

    // Load the app logo
    final logoBytes = await _loadAppLogo();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return pw.Stack(
            children: [
              // Background watermark
              pw.Positioned.fill(
                child: pw.Opacity(
                  opacity: 0.05,
                  child: pw.Center(
                    child: pw.Container(
                      width: 200,
                      height: 200,
                      child: _buildLogo(logoBytes),
                    ),
                  ),
                ),
              ),

              // Main content
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Header with logo and business info
                  _buildHeader(patient, logoBytes),

                  pw.SizedBox(height: 20),
                  pw.Divider(color: PdfColors.grey400, thickness: 0.5),
                  pw.SizedBox(height: 20),

                  // Patient details and booking info
                  _buildPatientAndBookingSection(patient),

                  pw.SizedBox(height: 20),

                  // Treatment breakdown table
                  _buildTreatmentTable(patient),

                  pw.SizedBox(height: 20),

                  // Summary section
                  _buildSummarySection(patient),

                  pw.SizedBox(height: 30),

                  // Thank you message and signature
                  _buildThankYouSection(),

                  pw.SizedBox(height: 20),

                  // Spacer to push disclaimer to bottom
                  pw.Spacer(),

                  // Disclaimer at the very bottom
                  _buildDisclaimer(),
                ],
              ),
            ],
          );
        },
      ),
    );

    // Save and open PDF
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name:
          'Booking_Confirmation_${patient.name}_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
  }

  // Load app logo from assets
  static Future<Uint8List> _loadAppLogo() async {
    try {
      final ByteData data = await rootBundle.load('assets/icons/appLogo.png');
      return data.buffer.asUint8List();
    } catch (e) {
      // Return empty bytes if logo loading fails
      return Uint8List(0);
    }
  }

  // Header with logo and business information
  static pw.Widget _buildHeader(
    PatientUpdateRequest patient,
    Uint8List logoBytes,
  ) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Logo
        pw.Container(width: 60, height: 60, child: _buildLogo(logoBytes)),

        pw.SizedBox(width: 20),

        // Business information
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                'KUMARAKOM',
                style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.black,
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                'Cheepunkal P.O. Kumarakom, kottayam, Kerala - 686563',
                style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                textAlign: pw.TextAlign.right,
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                'e-mail: unknown@gmail.com',
                style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                textAlign: pw.TextAlign.right,
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                'Mob: +91 9876543210 | +91 9786543210',
                style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                textAlign: pw.TextAlign.right,
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                'GST No: 32AABCU9603R1ZW',
                style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                textAlign: pw.TextAlign.right,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Logo with app image
  static pw.Widget _buildLogo(Uint8List logoBytes) {
    if (logoBytes.isEmpty) {
      // Fallback to custom logo if image loading fails
      return pw.Container(
        decoration: pw.BoxDecoration(
          color: PdfColors.green600,
          shape: pw.BoxShape.circle,
        ),
        child: pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              // Medical caduceus symbol
              pw.Container(
                width: 20,
                height: 20,
                child: pw.CustomPaint(
                  painter: (PdfGraphics canvas, PdfPoint size) {
                    // Draw caduceus symbol
                    canvas.setStrokeColor(PdfColors.white);
                    canvas.setLineWidth(1.5);

                    // Vertical staff
                    canvas.drawLine(size.x / 2, 2, size.x / 2, size.y - 2);

                    // Wings at top
                    canvas.drawLine(size.x / 2, 2, size.x / 2 - 3, 4);
                    canvas.drawLine(size.x / 2, 2, size.x / 2 + 3, 4);

                    // Snakes (simplified)
                    canvas.drawLine(size.x / 2 - 2, 6, size.x / 2 - 1, 8);
                    canvas.drawLine(size.x / 2 + 2, 6, size.x / 2 + 1, 8);
                  },
                ),
              ),
              pw.SizedBox(height: 2),
              // Leaf symbols around
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: [_buildLeaf(), _buildLeaf(), _buildLeaf()],
              ),
            ],
          ),
        ),
      );
    }

    // Use actual app logo
    return pw.Container(
      decoration: pw.BoxDecoration(
        shape: pw.BoxShape.circle,
        border: pw.Border.all(color: PdfColors.green600, width: 2),
      ),
      child: pw.ClipOval(
        child: pw.Image(pw.MemoryImage(logoBytes), fit: pw.BoxFit.cover),
      ),
    );
  }

  static pw.Widget _buildLeaf() {
    return pw.Container(
      width: 4,
      height: 4,
      decoration: pw.BoxDecoration(
        color: PdfColors.green300,
        shape: pw.BoxShape.circle,
      ),
    );
  }

  // Patient details and booking information
  static pw.Widget _buildPatientAndBookingSection(
    PatientUpdateRequest patient,
  ) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Patient Details
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Patient Details',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.green800,
                ),
              ),
              pw.SizedBox(height: 8),
              _buildDetailRow('Name', patient.name),
              _buildDetailRow('Address', patient.address),
              _buildDetailRow('WhatsApp Number', patient.phone),
            ],
          ),
        ),

        pw.Spacer(),

        // Booking Information
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              _buildDetailRow('Booked On', patient.dateAndTime, isStart: false),
              _buildDetailRow(
                'Treatment Date',
                _formatDate(DateTime.now()),
                isStart: false,
              ),
              _buildDetailRow('Treatment Time', '11:00 am', isStart: false),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildDetailRow(
    String label,
    String value, {
    bool isStart = true,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Row(
        crossAxisAlignment: isStart
            ? pw.CrossAxisAlignment.start
            : pw.CrossAxisAlignment.end,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey700,
            ),
          ),
          pw.SizedBox(width: 8),
          pw.Expanded(
            child: pw.Text(
              value,
              style: pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
            ),
          ),
        ],
      ),
    );
  }

  // Treatment breakdown table
  static pw.Widget _buildTreatmentTable(PatientUpdateRequest patient) {
    return pw.Container(
      width: double.infinity,
      child: pw.Column(
        children: [
          // Dashed line
          pw.Container(
            height: 1,
            child: pw.CustomPaint(
              painter: (PdfGraphics canvas, PdfPoint size) {
                canvas.setStrokeColor(PdfColors.grey400);
                canvas.setLineWidth(0.5);
                for (double x = 0; x < size.x; x += 4) {
                  canvas.drawLine(x, 0, x + 2, 0);
                }
              },
            ),
          ),

          pw.SizedBox(height: 15),

          // Table header
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: pw.BoxDecoration(
              color: PdfColors.green50,
              border: pw.Border.all(color: PdfColors.green200),
            ),
            child: pw.Row(
              children: [
                pw.Expanded(
                  flex: 3,
                  child: pw.Text(
                    'Treatment',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.green800,
                    ),
                  ),
                ),
                pw.Expanded(
                  flex: 1,
                  child: pw.Text(
                    'Price',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.green800,
                    ),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
                pw.Expanded(
                  flex: 1,
                  child: pw.Text(
                    'Male',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.green800,
                    ),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
                pw.Expanded(
                  flex: 1,
                  child: pw.Text(
                    'Female',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.green800,
                    ),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
                pw.Expanded(
                  flex: 1,
                  child: pw.Text(
                    'Total',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.green800,
                    ),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          // Table rows
          ..._buildTreatmentRows(patient),
        ],
      ),
    );
  }

  static List<pw.Widget> _buildTreatmentRows(PatientUpdateRequest patient) {
    List<pw.Widget> rows = [];

    // Get treatment counts from the patient data
    int maleCount = patient.maleCount;
    int femaleCount = patient.femaleCount;

    // If no treatments are specified, show a default row
    if (maleCount == 0 && femaleCount == 0) {
      rows.add(
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.grey200, width: 0.5),
            ),
          ),
          child: pw.Row(
            children: [
              pw.Expanded(
                flex: 3,
                child: pw.Text(
                  'Treatment Details',
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  '0',
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  '0',
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  '0',
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  '0',
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // Create a single treatment row with the counts
      double price = 230.0; // Default price
      double total = price * (maleCount + femaleCount);

      rows.add(
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.grey200, width: 0.5),
            ),
          ),
          child: pw.Row(
            children: [
              pw.Expanded(
                flex: 3,
                child: pw.Text(
                  'Treatment Session',
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  price.toStringAsFixed(0),
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  maleCount.toString(),
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  femaleCount.toString(),
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 1,
                child: pw.Text(
                  total.toStringAsFixed(0),
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                  textAlign: pw.TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return rows;
  }

  // Summary section
  static pw.Widget _buildSummarySection(PatientUpdateRequest patient) {
    return pw.Container(
      width: double.infinity,
      child: pw.Column(
        children: [
          // Dashed line
          pw.Container(
            height: 1,
            child: pw.CustomPaint(
              painter: (PdfGraphics canvas, PdfPoint size) {
                canvas.setStrokeColor(PdfColors.grey400);
                canvas.setLineWidth(0.5);
                for (double x = 0; x < size.x; x += 4) {
                  canvas.drawLine(x, 0, x + 2, 0);
                }
              },
            ),
          ),

          pw.SizedBox(height: 15),

          // Summary details
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  _buildSummaryRow(
                    'Total Amount',
                    patient.totalAmount.toStringAsFixed(0),
                    true,
                  ),
                  pw.SizedBox(height: 4),
                  _buildSummaryRow(
                    'Discount',
                    patient.discountAmount.toStringAsFixed(0),
                    false,
                  ),
                  pw.SizedBox(height: 4),
                  _buildSummaryRow(
                    'Advance',
                    patient.advanceAmount.toStringAsFixed(0),
                    false,
                  ),
                  pw.SizedBox(height: 4),
                  pw.Row(
                    mainAxisSize: pw.MainAxisSize.min,
                    children: [
                      pw.Text(
                        'Balance',
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.grey700,
                        ),
                      ),
                      pw.SizedBox(width: 20),
                      pw.Text(
                        patient.balanceAmount.toStringAsFixed(0),
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    'All values are in INR',
                    style: pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey700,
                      fontStyle: pw.FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildSummaryRow(String label, String value, bool isBold) {
    return pw.Row(
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
        ),
        pw.SizedBox(width: 20),
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            color: PdfColors.grey700,
          ),
        ),
      ],
    );
  }

  // Thank you section with signature
  static pw.Widget _buildThankYouSection() {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.end,
      children: [
        pw.Column(
          children: [
            pw.Text(
              'Thank you for choosing us',
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.green800,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              'Your well-being is our commitment, and we\'re honored\nyou\'ve entrusted us with your health journey',
              style: pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
              textAlign: pw.TextAlign.center,
            ),
            pw.SizedBox(height: 15),
            // Signature area
            pw.Container(
              width: 100,
              height: 30,
              child: pw.CustomPaint(
                painter: (PdfGraphics canvas, PdfPoint size) {
                  canvas.setStrokeColor(PdfColors.grey400);
                  canvas.setLineWidth(1);
                  // Draw a simple signature-like curve
                  canvas.drawLine(0, size.y / 2, size.x / 3, size.y / 3);
                  canvas.drawLine(
                    size.x / 3,
                    size.y / 3,
                    size.x * 2 / 3,
                    size.y * 2 / 3,
                  );
                  canvas.drawLine(
                    size.x * 2 / 3,
                    size.y * 2 / 3,
                    size.x,
                    size.y / 2,
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Disclaimer at the bottom of A4 page
  static pw.Widget _buildDisclaimer() {
    return pw.Container(
      width: double.infinity,
      child: pw.Column(
        children: [
          // Dashed line
          pw.Container(
            height: 1,
            child: pw.CustomPaint(
              painter: (PdfGraphics canvas, PdfPoint size) {
                canvas.setStrokeColor(PdfColors.grey400);
                canvas.setLineWidth(0.5);
                for (double x = 0; x < size.x; x += 4) {
                  canvas.drawLine(x, 0, x + 2, 0);
                }
              },
            ),
          ),

          pw.SizedBox(height: 8),

          pw.Text(
            'Booking amount is non-refundable, and it\'s important to arrive on the allotted time for your treatment',
            style: pw.TextStyle(
              fontSize: 8,
              color: PdfColors.grey600,
              fontStyle: pw.FontStyle.italic,
            ),
            textAlign: pw.TextAlign.center,
          ),
        ],
      ),
    );
  }

  static String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
