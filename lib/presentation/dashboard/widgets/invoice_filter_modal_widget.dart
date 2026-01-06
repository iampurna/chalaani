import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../widgets/custom_icon_widget.dart';

class InvoiceFilterModalWidget extends StatefulWidget {
  final Function({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? statuses,
    double? minAmount,
    double? maxAmount,
  })
  onApplyFilters;

  const InvoiceFilterModalWidget({super.key, required this.onApplyFilters});

  @override
  State<InvoiceFilterModalWidget> createState() =>
      _InvoiceFilterModalWidgetState();
}

class _InvoiceFilterModalWidgetState extends State<InvoiceFilterModalWidget> {
  DateTime? _startDate;
  DateTime? _endDate;
  final Set<String> _selectedStatuses = {};
  double _minAmount = 0;
  double _maxAmount = 10000;
  bool _useAmountFilter = false;

  final List<Map<String, dynamic>> _statusOptions = [
    {'value': 'paid', 'label': 'Paid', 'color': Colors.green},
    {'value': 'sent', 'label': 'Sent', 'color': Colors.blue},
    {'value': 'overdue', 'label': 'Overdue', 'color': Colors.red},
    {'value': 'draft', 'label': 'Draft', 'color': Colors.grey},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 12.w,
                    height: 0.5.h,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filter Invoices',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: _clearFilters,
                      child: const Text('Clear All'),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                _buildDateRangeSection(theme),
                SizedBox(height: 3.h),
                _buildStatusSection(theme),
                SizedBox(height: 3.h),
                _buildAmountRangeSection(theme),
                SizedBox(height: 4.h),
                _buildActionButtons(theme),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateRangeSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date Range',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          children: [
            Expanded(
              child: _buildDateField(
                theme,
                label: 'Start Date',
                date: _startDate,
                onTap: () => _selectDate(context, true),
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: _buildDateField(
                theme,
                label: 'End Date',
                date: _endDate,
                onTap: () => _selectDate(context, false),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateField(
    ThemeData theme, {
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.3),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 0.5.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date != null
                      ? '${date.day}/${date.month}/${date.year}'
                      : 'Select',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                CustomIconWidget(
                  iconName: 'calendar_today',
                  color: theme.colorScheme.primary,
                  size: 18,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: _statusOptions.map((status) {
            final isSelected = _selectedStatuses.contains(status['value']);
            return FilterChip(
              label: Text(status['label']),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedStatuses.add(status['value']);
                  } else {
                    _selectedStatuses.remove(status['value']);
                  }
                });
              },
              selectedColor: (status['color'] as Color).withValues(alpha: 0.2),
              checkmarkColor: status['color'],
              labelStyle: TextStyle(
                color: isSelected ? status['color'] : null,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAmountRangeSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Amount Range',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Switch(
              value: _useAmountFilter,
              onChanged: (value) {
                setState(() {
                  _useAmountFilter = value;
                });
              },
            ),
          ],
        ),
        if (_useAmountFilter) SizedBox(height: 2.h),
        if (_useAmountFilter)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${_minAmount.toStringAsFixed(0)}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '\$${_maxAmount.toStringAsFixed(0)}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        if (_useAmountFilter)
          RangeSlider(
            values: RangeValues(_minAmount, _maxAmount),
            min: 0,
            max: 10000,
            divisions: 100,
            labels: RangeLabels(
              '\$${_minAmount.toStringAsFixed(0)}',
              '\$${_maxAmount.toStringAsFixed(0)}',
            ),
            onChanged: (values) {
              setState(() {
                _minAmount = values.start;
                _maxAmount = values.end;
              });
            },
          ),
      ],
    );
  }

  Widget _buildActionButtons(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 1.5.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Cancel'),
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: ElevatedButton(
            onPressed: _applyFilters,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 1.5.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Apply Filters'),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (_startDate ?? DateTime.now())
          : (_endDate ?? DateTime.now()),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _clearFilters() {
    setState(() {
      _startDate = null;
      _endDate = null;
      _selectedStatuses.clear();
      _minAmount = 0;
      _maxAmount = 10000;
      _useAmountFilter = false;
    });
  }

  void _applyFilters() {
    widget.onApplyFilters(
      startDate: _startDate,
      endDate: _endDate,
      statuses: _selectedStatuses.isNotEmpty
          ? _selectedStatuses.toList()
          : null,
      minAmount: _useAmountFilter ? _minAmount : null,
      maxAmount: _useAmountFilter ? _maxAmount : null,
    );
    Navigator.pop(context);
  }
}
