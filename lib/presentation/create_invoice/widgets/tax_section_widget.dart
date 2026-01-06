import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

/// Widget for tax calculation toggle and input
class TaxSectionWidget extends StatelessWidget {
  final bool taxEnabled;
  final double taxPercentage;
  final Function(bool) onTaxToggled;
  final Function(double) onTaxChanged;

  const TaxSectionWidget({
    super.key,
    required this.taxEnabled,
    required this.taxPercentage,
    required this.onTaxToggled,
    required this.onTaxChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add Tax',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Switch(value: taxEnabled, onChanged: onTaxToggled),
            ],
          ),
          taxEnabled
              ? Column(
                  children: [
                    SizedBox(height: 2.h),
                    TextField(
                      controller: TextEditingController(
                        text: taxPercentage.toString(),
                      ),
                      decoration: InputDecoration(
                        labelText: 'Tax Percentage',
                        hintText: '0',
                        suffixText: '%',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d*'),
                        ),
                      ],
                      onChanged: (value) {
                        final parsed = double.tryParse(value);
                        if (parsed != null) {
                          onTaxChanged(parsed);
                        }
                      },
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
