import 'package:chalaani/presentation/create_invoice/widgets/client_picker_modal.dart';
import 'package:chalaani/presentation/create_invoice/widgets/client_section_widget.dart';
import 'package:chalaani/presentation/create_invoice/widgets/invoice_details_widget.dart';
import 'package:chalaani/presentation/create_invoice/widgets/line_item_card_widget.dart';
import 'package:chalaani/presentation/create_invoice/widgets/notes_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/tax_section_widget.dart';
import './widgets/total_summary_widget.dart';

/// Create Invoice Screen
/// Enables comprehensive invoice creation through mobile-optimized form interface
class CreateInvoice extends StatefulWidget {
  const CreateInvoice({super.key});

  @override
  State<CreateInvoice> createState() => _CreateInvoiceState();
}

class _CreateInvoiceState extends State<CreateInvoice> {
  // Invoice state
  String _invoiceNumber =
      'INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
  Map<String, dynamic>? _selectedClient;
  DateTime _invoiceDate = DateTime.now();
  DateTime _dueDate = DateTime.now().add(const Duration(days: 30));
  String _selectedCurrency = 'USD';
  bool _taxEnabled = false;
  double _taxPercentage = 0.0;
  String _notes = '';

  // Line items
  final List<Map<String, dynamic>> _lineItems = [
    {'description': '', 'quantity': 1.0, 'rate': 0.0},
  ];

  // Auto-save state
  bool _hasUnsavedChanges = false;

  @override
  void initState() {
    super.initState();
    _loadDraftIfExists();
  }

  void _loadDraftIfExists() {
    // Auto-load draft functionality would go here
  }

  double get _subtotal {
    return _lineItems.fold(0.0, (sum, item) {
      final quantity = double.tryParse(item['quantity'].toString()) ?? 0.0;
      final rate = double.tryParse(item['rate'].toString()) ?? 0.0;
      return sum + (quantity * rate);
    });
  }

  double get _taxAmount {
    return _taxEnabled ? (_subtotal * _taxPercentage / 100) : 0.0;
  }

  double get _total {
    return _subtotal + _taxAmount;
  }

  void _markAsChanged() {
    if (!_hasUnsavedChanges) {
      setState(() {
        _hasUnsavedChanges = true;
      });
    }
  }

  Future<void> _selectClient() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ClientPickerModal(selectedClient: _selectedClient),
    );

    if (result != null) {
      setState(() {
        _selectedClient = result;
        _markAsChanged();
      });
    }
  }

  void _addLineItem() {
    setState(() {
      _lineItems.add({'description': '', 'quantity': 1.0, 'rate': 0.0});
      _markAsChanged();
    });
  }

  void _updateLineItem(int index, String field, String value) {
    setState(() {
      if (field == 'quantity' || field == 'rate') {
        _lineItems[index][field] = double.tryParse(value) ?? 0.0;
      } else {
        _lineItems[index][field] = value;
      }
      _markAsChanged();
    });
  }

  void _deleteLineItem(int index) {
    setState(() {
      _lineItems.removeAt(index);
      _markAsChanged();
    });
  }

  Future<bool> _onWillPop() async {
    if (!_hasUnsavedChanges) {
      return true;
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Unsaved Changes'),
        content: const Text(
          'You have unsaved changes. Do you want to discard them?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'Discard',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  bool _validateForm() {
    if (_selectedClient == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a client')));
      return false;
    }

    if (_lineItems.isEmpty ||
        _lineItems.every((item) => (item['description'] as String).isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one line item')),
      );
      return false;
    }

    return true;
  }

  void _saveAsDraft() {
    if (!_validateForm()) return;

    // Save draft logic would go here
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Invoice saved as draft')));

    setState(() {
      _hasUnsavedChanges = false;
    });
  }

  void _continueToPreview() {
    if (!_validateForm()) return;

    Navigator.pushNamed(
      context,
      '/invoice-preview',
      arguments: {
        'invoiceNumber': _invoiceNumber,
        'client': _selectedClient,
        'invoiceDate': _invoiceDate,
        'dueDate': _dueDate,
        'currency': _selectedCurrency,
        'lineItems': _lineItems,
        'taxEnabled': _taxEnabled,
        'taxPercentage': _taxPercentage,
        'notes': _notes,
        'subtotal': _subtotal,
        'taxAmount': _taxAmount,
        'total': _total,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        appBar: CustomAppBar(
          title: _invoiceNumber,
          style: CustomAppBarStyle.centered,
          leading: IconButton(
            icon: CustomIconWidget(
              iconName: 'close',
              color: theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: () async {
              final shouldPop = await _onWillPop();
              if (shouldPop && context.mounted) {
                Navigator.pop(context);
              }
            },
          ),
          actions: [
            CustomAppBarAction(
              icon: Icons.visibility_outlined,
              onPressed: _continueToPreview,
              tooltip: 'Preview',
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Client Section
                    ClientSectionWidget(
                      selectedClient: _selectedClient,
                      onSelectClient: _selectClient,
                    ),
                    SizedBox(height: 2.h),

                    // Invoice Details
                    InvoiceDetailsWidget(
                      invoiceDate: _invoiceDate,
                      dueDate: _dueDate,
                      selectedCurrency: _selectedCurrency,
                      onInvoiceDateChanged: (date) {
                        setState(() {
                          _invoiceDate = date;
                          _markAsChanged();
                        });
                      },
                      onDueDateChanged: (date) {
                        setState(() {
                          _dueDate = date;
                          _markAsChanged();
                        });
                      },
                      onCurrencyChanged: (currency) {
                        setState(() {
                          _selectedCurrency = currency;
                          _markAsChanged();
                        });
                      },
                    ),
                    SizedBox(height: 2.h),

                    // Line Items Section
                    Text(
                      'Line Items',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),

                    // Line Items List
                    ..._lineItems.asMap().entries.map((entry) {
                      return LineItemCardWidget(
                        item: entry.value,
                        index: entry.key,
                        onItemChanged: _updateLineItem,
                        onItemDeleted: _deleteLineItem,
                      );
                    }),

                    // Add Item Button
                    InkWell(
                      onTap: _addLineItem,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: theme.colorScheme.primary,
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomIconWidget(
                              iconName: 'add',
                              color: theme.colorScheme.primary,
                              size: 24,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Add Item',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 2.h),

                    // Tax Section
                    TaxSectionWidget(
                      taxEnabled: _taxEnabled,
                      taxPercentage: _taxPercentage,
                      onTaxToggled: (value) {
                        setState(() {
                          _taxEnabled = value;
                          _markAsChanged();
                        });
                      },
                      onTaxChanged: (value) {
                        setState(() {
                          _taxPercentage = value;
                          _markAsChanged();
                        });
                      },
                    ),
                    SizedBox(height: 2.h),

                    // Notes Section
                    NotesSectionWidget(
                      notes: _notes,
                      onNotesChanged: (value) {
                        setState(() {
                          _notes = value;
                          _markAsChanged();
                        });
                      },
                    ),
                    SizedBox(height: 2.h),

                    // Total Summary
                    TotalSummaryWidget(
                      subtotal: _subtotal,
                      taxAmount: _taxAmount,
                      total: _total,
                      currency: _selectedCurrency,
                    ),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons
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
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _saveAsDraft,
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                        ),
                        child: const Text('Save as Draft'),
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _continueToPreview,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                        ),
                        child: const Text('Preview'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
