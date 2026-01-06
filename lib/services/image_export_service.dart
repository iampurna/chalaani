import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:widgets_to_image/widgets_to_image.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ImageExportService {
  /// Generate invoice image with specified format and quality
  Future<Uint8List> generateInvoiceImage({
    required Widget invoiceWidget,
    required String format,
    required String quality,
  }) async {
    try {
      // Create controller for widget to image conversion
      final WidgetsToImageController controller = WidgetsToImageController();

      // Capture widget as image
      final Uint8List? bytes = await controller.capture();

      if (bytes == null) {
        throw Exception('Failed to capture invoice widget');
      }

      // Decode image
      img.Image? image = img.decodeImage(bytes);
      if (image == null) {
        throw Exception('Failed to decode captured image');
      }

      // Apply quality settings
      final int targetDPI = _getTargetDPI(quality);
      final int compressionQuality = _getCompressionQuality(quality);

      // Resize based on DPI (if needed for print quality)
      if (quality == 'Print (300 DPI)') {
        // Scale up for print quality
        image = img.copyResize(
          image,
          width: (image.width * 1.5).toInt(),
          height: (image.height * 1.5).toInt(),
          interpolation: img.Interpolation.cubic,
        );
      }

      // Encode to specified format
      Uint8List result;
      if (format == 'PNG') {
        result = Uint8List.fromList(
          img.encodePng(image, level: compressionQuality),
        );
      } else if (format == 'JPEG') {
        result = Uint8List.fromList(
          img.encodeJpg(image, quality: compressionQuality),
        );
      } else {
        throw Exception('Unsupported format: $format');
      }

      return result;
    } catch (e) {
      throw Exception('Failed to generate invoice image: $e');
    }
  }

  /// Save image to device storage
  Future<String> saveImage({
    required Uint8List imageBytes,
    required String format,
    required String invoiceNumber,
  }) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final extension = format.toLowerCase();
      final fileName = '${invoiceNumber}_$timestamp.$extension';
      final filePath = '${directory.path}/$fileName';

      final file = File(filePath);
      await file.writeAsBytes(imageBytes);

      return filePath;
    } catch (e) {
      throw Exception('Failed to save image: $e');
    }
  }

  /// Share image via platform share UI
  Future<void> shareImage({
    required String filePath,
    required String invoiceNumber,
  }) async {
    try {
      await Share.shareXFiles(
        [XFile(filePath)],
        subject: 'Invoice $invoiceNumber',
        text: 'Please find the invoice attached.',
      );
    } catch (e) {
      throw Exception('Failed to share image: $e');
    }
  }

  /// Get target DPI based on quality setting
  int _getTargetDPI(String quality) {
    switch (quality) {
      case 'Standard':
        return 72;
      case 'High':
        return 150;
      case 'Print (300 DPI)':
        return 300;
      default:
        return 150;
    }
  }

  /// Get compression quality based on quality setting
  int _getCompressionQuality(String quality) {
    switch (quality) {
      case 'Standard':
        return 70;
      case 'High':
        return 90;
      case 'Print (300 DPI)':
        return 95;
      default:
        return 85;
    }
  }

  /// Capture widget to image bytes using controller
  Future<Uint8List?> captureWidget(WidgetsToImageController controller) async {
    try {
      return await controller.capture();
    } catch (e) {
      throw Exception('Failed to capture widget: $e');
    }
  }
}
