import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class InvoiceHeaderWidget extends StatelessWidget {
  final String selectedTemplate;
  final VoidCallback onBackPressed;
  final VoidCallback onTemplatePressed;
  final VoidCallback onSharePressed;

  const InvoiceHeaderWidget({
    super.key,
    required this.selectedTemplate,
    required this.onBackPressed,
    required this.onTemplatePressed,
    required this.onSharePressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              onBackPressed();
            },
            icon: CustomIconWidget(
              iconName: 'arrow_back',
              color: theme.colorScheme.onSurface,
              size: 24,
            ),
            tooltip: 'Back',
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                onTemplatePressed();
              },
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: 'palette',
                      color: theme.colorScheme.primary,
                      size: 18,
                    ),
                    SizedBox(width: 2.w),
                    Flexible(
                      child: Text(
                        selectedTemplate,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 1.w),
                    CustomIconWidget(
                      iconName: 'arrow_drop_down',
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 2.w),
          IconButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              onSharePressed();
            },
            icon: CustomIconWidget(
              iconName: 'share',
              color: theme.colorScheme.onSurface,
              size: 24,
            ),
            tooltip: 'Share',
          ),
        ],
      ),
    );
  }
}
