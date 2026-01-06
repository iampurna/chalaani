import 'dart:io';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PdfService {
  Future<Uint8List> generateInvoicePdf({
    required Map<String, dynamic> invoiceData,
    required String template,
  }) async {
    final pdf = pw.Document();

    // Load business logo if available
    pw.ImageProvider? logoImage;
    if (invoiceData['businessLogo'] != null &&
        invoiceData['businessLogo'].toString().isNotEmpty) {
      try {
        if (invoiceData['businessLogo'].toString().startsWith('http')) {
          final response = await http.get(
            Uri.parse(invoiceData['businessLogo']),
          );
          if (response.statusCode == 200) {
            logoImage = pw.MemoryImage(response.bodyBytes);
          }
        } else {
          final file = File(invoiceData['businessLogo']);
          if (await file.exists()) {
            logoImage = pw.MemoryImage(await file.readAsBytes());
          }
        }
      } catch (e) {
        // Logo loading failed, continue without logo
      }
    }

    // Generate PDF based on template
    switch (template) {
      case 'Minimalist Pro':
        pdf.addPage(_buildMinimalistTemplate(invoiceData, logoImage));
        break;
      case 'Corporate Formal':
        pdf.addPage(_buildCorporateTemplate(invoiceData, logoImage));
        break;
      case 'Creative Studio':
        pdf.addPage(_buildCreativeTemplate(invoiceData, logoImage));
        break;
      default:
        pdf.addPage(_buildStandardTemplate(invoiceData, logoImage));
    }

    return pdf.save();
  }

  /// Generates invoice PDF and returns base64 encoded string for email attachment
  Future<String> generateInvoicePdfBase64({
    required Map<String, dynamic> invoiceData,
    required String template,
  }) async {
    try {
      // Generate PDF bytes
      final pdfBytes = await generateInvoicePdf(
        invoiceData: invoiceData,
        template: template,
      );

      // Convert to base64
      final base64String = base64Encode(pdfBytes);
      return base64String;
    } catch (e) {
      throw Exception('Failed to generate PDF base64: ${e.toString()}');
    }
  }

  pw.Page _buildStandardTemplate(
    Map<String, dynamic> data,
    pw.ImageProvider? logo,
  ) {
    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _buildHeader(data, logo),
          pw.SizedBox(height: 30),
          _buildInvoiceInfo(data),
          pw.SizedBox(height: 30),
          _buildLineItemsTable(data),
          pw.SizedBox(height: 20),
          _buildTotals(data),
          pw.Spacer(),
          _buildFooter(data),
        ],
      ),
    );
  }

  pw.Page _buildMinimalistTemplate(
    Map<String, dynamic> data,
    pw.ImageProvider? logo,
  ) {
    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'INVOICE',
                    style: pw.TextStyle(
                      fontSize: 32,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey800,
                    ),
                  ),
                  pw.Text(
                    data['invoiceNumber'] ?? '',
                    style: const pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.grey600,
                    ),
                  ),
                ],
              ),
              if (logo != null)
                pw.Container(width: 80, height: 80, child: pw.Image(logo)),
            ],
          ),
          pw.SizedBox(height: 40),
          pw.Divider(color: PdfColors.grey300),
          pw.SizedBox(height: 20),
          _buildInvoiceInfo(data),
          pw.SizedBox(height: 30),
          _buildLineItemsTable(data, minimalist: true),
          pw.SizedBox(height: 20),
          _buildTotals(data, minimalist: true),
          pw.Spacer(),
          _buildFooter(data),
        ],
      ),
    );
  }

  pw.Page _buildCorporateTemplate(
    Map<String, dynamic> data,
    pw.ImageProvider? logo,
  ) {
    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            color: PdfColor.fromHex('#1a237e'),
            padding: const pw.EdgeInsets.all(20),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      data['businessName'] ?? '',
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      'INVOICE',
                      style: const pw.TextStyle(
                        fontSize: 16,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ),
                if (logo != null)
                  pw.Container(width: 60, height: 60, child: pw.Image(logo)),
              ],
            ),
          ),
          pw.SizedBox(height: 30),
          _buildInvoiceInfo(data),
          pw.SizedBox(height: 30),
          _buildLineItemsTable(data, corporate: true),
          pw.SizedBox(height: 20),
          _buildTotals(data, corporate: true),
          pw.Spacer(),
          _buildFooter(data),
        ],
      ),
    );
  }

  pw.Page _buildCreativeTemplate(
    Map<String, dynamic> data,
    pw.ImageProvider? logo,
  ) {
    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            decoration: pw.BoxDecoration(
              gradient: const pw.LinearGradient(
                colors: [PdfColors.purple, PdfColors.deepPurple],
              ),
              borderRadius: pw.BorderRadius.circular(10),
            ),
            padding: const pw.EdgeInsets.all(20),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'INVOICE',
                      style: pw.TextStyle(
                        fontSize: 28,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.Text(
                      data['invoiceNumber'] ?? '',
                      style: const pw.TextStyle(
                        fontSize: 14,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ),
                if (logo != null)
                  pw.Container(width: 70, height: 70, child: pw.Image(logo)),
              ],
            ),
          ),
          pw.SizedBox(height: 30),
          _buildInvoiceInfo(data),
          pw.SizedBox(height: 30),
          _buildLineItemsTable(data, creative: true),
          pw.SizedBox(height: 20),
          _buildTotals(data, creative: true),
          pw.Spacer(),
          _buildFooter(data),
        ],
      ),
    );
  }

  pw.Widget _buildHeader(Map<String, dynamic> data, pw.ImageProvider? logo) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              data['businessName'] ?? '',
              style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 5),
            pw.Text(data['businessEmail'] ?? ''),
            pw.Text(data['businessPhone'] ?? ''),
            pw.Text(data['businessAddress'] ?? ''),
          ],
        ),
        if (logo != null)
          pw.Container(width: 100, height: 100, child: pw.Image(logo)),
      ],
    );
  }

  pw.Widget _buildInvoiceInfo(Map<String, dynamic> data) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Bill To:',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 5),
            pw.Text(data['clientName'] ?? ''),
            pw.Text(data['clientEmail'] ?? ''),
            pw.Text(data['clientPhone'] ?? ''),
            pw.Text(data['clientAddress'] ?? ''),
          ],
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Text(
              'Invoice #: ${data['invoiceNumber'] ?? ''}',
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 5),
            pw.Text('Date: ${data['date'] ?? ''}'),
            pw.Text('Due Date: ${data['dueDate'] ?? ''}'),
          ],
        ),
      ],
    );
  }

  pw.Widget _buildLineItemsTable(
    Map<String, dynamic> data, {
    bool minimalist = false,
    bool corporate = false,
    bool creative = false,
  }) {
    final lineItems = data['lineItems'] as List? ?? [];

    PdfColor headerColor = PdfColors.grey300;
    if (corporate) headerColor = PdfColor.fromHex('#1a237e');
    if (creative) headerColor = PdfColors.purple;

    return pw.Table(
      border: pw.TableBorder.all(
        color: minimalist ? PdfColors.grey300 : PdfColors.grey400,
      ),
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: headerColor),
          children: [
            _buildTableCell(
              'Description',
              isHeader: true,
              textColor: corporate || creative ? PdfColors.white : null,
            ),
            _buildTableCell(
              'Qty',
              isHeader: true,
              textColor: corporate || creative ? PdfColors.white : null,
            ),
            _buildTableCell(
              'Rate',
              isHeader: true,
              textColor: corporate || creative ? PdfColors.white : null,
            ),
            _buildTableCell(
              'Amount',
              isHeader: true,
              textColor: corporate || creative ? PdfColors.white : null,
            ),
          ],
        ),
        ...lineItems.map((item) {
          return pw.TableRow(
            children: [
              _buildTableCell(item['description'] ?? ''),
              _buildTableCell(item['quantity']?.toString() ?? ''),
              _buildTableCell(
                '${data['currencySymbol'] ?? ''}${item['rate']?.toStringAsFixed(2) ?? '0.00'}',
              ),
              _buildTableCell(
                '${data['currencySymbol'] ?? ''}${item['amount']?.toStringAsFixed(2) ?? '0.00'}',
              ),
            ],
          );
        }).toList(),
      ],
    );
  }

  pw.Widget _buildTableCell(
    String text, {
    bool isHeader = false,
    PdfColor? textColor,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: textColor,
        ),
      ),
    );
  }

  pw.Widget _buildTotals(
    Map<String, dynamic> data, {
    bool minimalist = false,
    bool corporate = false,
    bool creative = false,
  }) {
    final currencySymbol = data['currencySymbol'] ?? '';

    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Container(
        width: 250,
        child: pw.Column(
          children: [
            _buildTotalRow(
              'Subtotal:',
              '$currencySymbol${data['subtotal']?.toStringAsFixed(2) ?? '0.00'}',
            ),
            _buildTotalRow(
              'Tax:',
              '$currencySymbol${data['totalTax']?.toStringAsFixed(2) ?? '0.00'}',
            ),
            pw.Divider(),
            _buildTotalRow(
              'Total:',
              '$currencySymbol${data['total']?.toStringAsFixed(2) ?? '0.00'}',
              isBold: true,
              fontSize: 16,
            ),
          ],
        ),
      ),
    );
  }

  pw.Widget _buildTotalRow(
    String label,
    String value, {
    bool isBold = false,
    double fontSize = 12,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: fontSize,
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: fontSize,
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildFooter(Map<String, dynamic> data) {
    final List<pw.Widget> footerWidgets = [];

    if (data['notes'] != null && data['notes'].toString().isNotEmpty) {
      footerWidgets.add(
        pw.Text('Notes:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
      );
      footerWidgets.add(pw.SizedBox(height: 5));
      footerWidgets.add(pw.Text(data['notes']));
      footerWidgets.add(pw.SizedBox(height: 10));
    }

    if (data['terms'] != null && data['terms'].toString().isNotEmpty) {
      footerWidgets.add(
        pw.Text('Terms:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
      );
      footerWidgets.add(pw.SizedBox(height: 5));
      footerWidgets.add(pw.Text(data['terms']));
    }

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: footerWidgets,
    );
  }

  Future<String> savePdfToFile(Uint8List pdfBytes, String fileName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsBytes(pdfBytes);
      return file.path;
    } catch (e) {
      throw Exception('Failed to save PDF: $e');
    }
  }

  Future<void> sharePdf(Uint8List pdfBytes, String fileName) async {
    try {
      await Printing.sharePdf(bytes: pdfBytes, filename: fileName);
    } catch (e) {
      throw Exception('Failed to share PDF: $e');
    }
  }

  Future<void> printPdf(Uint8List pdfBytes) async {
    try {
      await Printing.layoutPdf(onLayout: (format) async => pdfBytes);
    } catch (e) {
      throw Exception('Failed to print PDF: $e');
    }
  }
}
