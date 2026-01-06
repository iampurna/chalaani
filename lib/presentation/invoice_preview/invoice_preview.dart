import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:widgets_to_image/widgets_to_image.dart';
import 'package:image/image.dart' as img;

import '../../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/export_options_widget.dart';
import './widgets/invoice_content_widget.dart';
import './widgets/invoice_header_widget.dart';
import './widgets/template_selector_widget.dart';
import '../../services/image_export_service.dart';
import '../../services/pdf_service.dart';

class InvoicePreview extends StatefulWidget {
  const InvoicePreview({super.key});

  @override
  State<InvoicePreview> createState() => _InvoicePreviewState();
}

class _InvoicePreviewState extends State<InvoicePreview> {
  final TransformationController _transformationController =
      TransformationController();
  final WidgetsToImageController _imageController = WidgetsToImageController();
  final ImageExportService _imageExportService = ImageExportService();
  final PdfService _pdfService = PdfService();
  String _selectedTemplate = 'Standard';
  bool _isExporting = false;
  double _exportProgress = 0.0;

  // Mock invoice data
  final Map<String, dynamic> _invoiceData = {
    "invoiceNumber": "INV-2025-001",
    "date": "2025-12-23",
    "dueDate": "2026-01-23",
    "businessName": "Chalaani Solutions",
    "businessEmail": "contact@chalaani.com",
    "businessPhone": "+977 9841234567",
    "businessAddress": "Kathmandu, Nepal",
    "businessLogo":
        "https://img.rocket.new/generatedImages/rocket_gen_img_153cda226-1766485769324.png",
    "businessLogoSemanticLabel":
        "Chalaani Solutions company logo with blue and white design",
    "clientName": "Rajesh Kumar",
    "clientEmail": "rajesh@example.com",
    "clientPhone": "+977 9851234567",
    "clientAddress": "Pokhara, Nepal",
    "lineItems": [
      {
        "description": "Website Development",
        "quantity": 1,
        "rate": 50000.0,
        "tax": 13.0,
        "amount": 56500.0,
      },
      {
        "description": "Mobile App Design",
        "quantity": 2,
        "rate": 25000.0,
        "tax": 13.0,
        "amount": 56500.0,
      },
      {
        "description": "SEO Optimization",
        "quantity": 1,
        "rate": 15000.0,
        "tax": 13.0,
        "amount": 16950.0,
      },
    ],
    "subtotal": 115000.0,
    "totalTax": 14950.0,
    "total": 129950.0,
    "currency": "NPR",
    "currencySymbol": "₨",
    "notes": "Payment due within 30 days. Thank you for your business!",
    "terms": "Late payments may incur additional charges.",
  };

  final List<Map<String, dynamic>> _templates = [
    {
      "name": "Standard",
      "isFree": true,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1052a4933-1764683019643.png",
      "thumbnailSemanticLabel":
          "Standard invoice template with clean white background and professional layout",
    },
    {
      "name": "Minimalist Pro",
      "isFree": false,
      "cost": 20,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1086f1ad3-1764998219078.png",
      "thumbnailSemanticLabel":
          "Minimalist Pro template with elegant typography and subtle gray accents",
    },
    {
      "name": "Corporate Formal",
      "isFree": false,
      "cost": 20,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1c6f823b6-1764665682242.png",
      "thumbnailSemanticLabel":
          "Corporate Formal template with navy blue header and structured layout",
    },
    {
      "name": "Creative Studio",
      "isFree": false,
      "cost": 20,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_177e5240c-1764648369778.png",
      "thumbnailSemanticLabel":
          "Creative Studio template with colorful design elements and modern styling",
    },
  ];

  int _userCoins = 75;

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _showTemplateSelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TemplateSelectorWidget(
        templates: _templates,
        selectedTemplate: _selectedTemplate,
        userCoins: _userCoins,
        onTemplateSelected: (template) {
          setState(() {
            _selectedTemplate = template;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showExportOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ExportOptionsWidget(
        userCoins: _userCoins,
        onExport: _handleExport,
        invoiceData: _invoiceData,
        selectedTemplate: _selectedTemplate,
      ),
    );
  }

  Future<void> _handleExport(String format, String quality) async {
    Navigator.pop(context);

    setState(() {
      _isExporting = true;
      _exportProgress = 0.0;
    });

    try {
      // Update progress
      setState(() => _exportProgress = 0.3);

      if (format == 'PDF') {
        // Generate PDF
        final pdfBytes = await _pdfService.generateInvoicePdf(
          invoiceData: _invoiceData,
          template: _selectedTemplate,
        );
        setState(() => _exportProgress = 0.7);

        // Save PDF (implementation depends on platform)
        // For now, just simulate completion
        await Future.delayed(const Duration(milliseconds: 500));
      } else if (format == 'PNG' || format == 'JPEG') {
        // Capture widget as image
        final imageBytes = await _imageController.capture();
        if (imageBytes == null) {
          throw Exception('Failed to capture invoice');
        }
        setState(() => _exportProgress = 0.5);

        // Process image with quality settings
        final processedBytes = await _processImageWithQuality(
          imageBytes,
          format,
          quality,
        );
        setState(() => _exportProgress = 0.8);

        // Save image
        final filePath = await _imageExportService.saveImage(
          imageBytes: processedBytes,
          format: format,
          invoiceNumber: _invoiceData['invoiceNumber'],
        );
        setState(() => _exportProgress = 0.95);
      }

      setState(() => _exportProgress = 1.0);
      await Future.delayed(const Duration(milliseconds: 300));

      setState(() => _isExporting = false);

      if (mounted) {
        _showSuccessDialog(format);
      }
    } catch (e) {
      setState(() => _isExporting = false);
      if (mounted) {
        _showErrorDialog(e.toString());
      }
    }
  }

  Future<Uint8List> _processImageWithQuality(
    Uint8List bytes,
    String format,
    String quality,
  ) async {
    // Import image package for processing
    final img.Image? image = img.decodeImage(bytes);
    if (image == null) {
      throw Exception('Failed to decode image');
    }

    // Apply quality settings
    final int compressionQuality = _getCompressionQuality(quality);
    img.Image processedImage = image;

    // Scale for print quality
    if (quality == 'Print (300 DPI)') {
      processedImage = img.copyResize(
        image,
        width: (image.width * 1.5).toInt(),
        height: (image.height * 1.5).toInt(),
        interpolation: img.Interpolation.cubic,
      );
    }

    // Encode with quality
    if (format == 'PNG') {
      return Uint8List.fromList(
        img.encodePng(processedImage, level: compressionQuality ~/ 10),
      );
    } else {
      return Uint8List.fromList(
        img.encodeJpg(processedImage, quality: compressionQuality),
      );
    }
  }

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

  void _showErrorDialog(String error) {
    final theme = Theme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'error',
              color: theme.colorScheme.error,
              size: 28,
            ),
            SizedBox(width: 2.w),
            Text('Export Failed', style: theme.textTheme.titleLarge),
          ],
        ),
        content: Text(
          'Failed to export invoice. Please try again.',
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(String format) {
    final theme = Theme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: theme.colorScheme.primary,
              size: 28,
            ),
            SizedBox(width: 2.w),
            Text('Export Successful', style: theme.textTheme.titleLarge),
          ],
        ),
        content: Text(
          'Invoice exported as $format successfully. Would you like to open the file?',
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Open file logic would go here
            },
            child: const Text('Open File'),
          ),
        ],
      ),
    );
  }

  void _handleShare() {
    HapticFeedback.lightImpact();
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 3.h),
              Text('Share Invoice', style: theme.textTheme.titleLarge),
              SizedBox(height: 3.h),
              Wrap(
                spacing: 4.w,
                runSpacing: 2.h,
                alignment: WrapAlignment.center,
                children: [
                  _buildShareOption(
                    icon: 'email',
                    label: 'Email',
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  _buildShareOption(
                    icon: 'message',
                    label: 'Message',
                    onTap: () {
                      Navigator.pop(context);
                      // Message share logic
                    },
                  ),
                  _buildShareOption(
                    icon: 'more_horiz',
                    label: 'More',
                    onTap: () {
                      Navigator.pop(context);
                      // System share sheet
                    },
                  ),
                ],
              ),
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 20.w,
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Column(
          children: [
            Container(
              width: 15.w,
              height: 15.w,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: icon,
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              label,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                InvoiceHeaderWidget(
                  selectedTemplate: _selectedTemplate,
                  onBackPressed: () => Navigator.pop(context),
                  onTemplatePressed: _showTemplateSelector,
                  onSharePressed: _handleShare,
                ),
                Expanded(
                  child: InteractiveViewer(
                    transformationController: _transformationController,
                    minScale: 0.5,
                    maxScale: 3.0,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(4.w),
                      child: InvoiceContentWidget(
                        invoiceData: _invoiceData,
                        template: _selectedTemplate,
                        showWatermark: _selectedTemplate == 'Standard',
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.shadow.withValues(alpha: 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showExportOptions,
                          icon: CustomIconWidget(
                            iconName: 'picture_as_pdf',
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                          label: const Text('Export PDF'),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                          ),
                        ),
                      ),
                      SizedBox(width: 2.w),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _handleExport('Image', 'High'),
                          icon: CustomIconWidget(
                            iconName: 'image',
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Save Image'),
                              SizedBox(width: 1.w),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 1.5.w,
                                  vertical: 0.3.h,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '30',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (_isExporting)
              Container(
                color: Colors.black.withValues(alpha: 0.7),
                child: Center(
                  child: Container(
                    width: 80.w,
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          value: _exportProgress,
                          strokeWidth: 3,
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Exporting Invoice...',
                          style: theme.textTheme.titleMedium,
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          '${(_exportProgress * 100).toInt()}%',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
