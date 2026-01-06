import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Widget for invoice notes and terms
class NotesSectionWidget extends StatelessWidget {
  final String notes;
  final Function(String) onNotesChanged;

  const NotesSectionWidget({
    super.key,
    required this.notes,
    required this.onNotesChanged,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notes & Terms',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          TextField(
            controller: TextEditingController(text: notes),
            decoration: InputDecoration(
              hintText:
                  'Add payment terms, notes, or additional information...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            maxLines: 4,
            onChanged: onNotesChanged,
          ),
        ],
      ),
    );
  }
}
