import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

/// One part of the order on the review step. Opens to show the details, and
/// has a button that goes back to the step where they are changed.
class OrderReviewSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String summary;
  final bool isDone;
  final VoidCallback? onEdit;
  final bool isOpen;
  final List<Widget> children;

  const OrderReviewSection({
    super.key,
    required this.icon,
    required this.title,
    required this.summary,
    required this.children,
    this.isDone = true,
    this.isOpen = false,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final color = isDone ? colors.primary : colors.red;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: isDone ? colors.border : colors.red),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: colors.surface,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          initiallyExpanded: isOpen,
          shape: const Border(),
          collapsedShape: const Border(),
          iconColor: colors.muted,
          collapsedIconColor: colors.muted,
          tilePadding: const EdgeInsets.fromLTRB(14, 6, 12, 6),
          childrenPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          controlAffinity: ListTileControlAffinity.trailing,
          leading: CircleAvatar(
            radius: 19,
            backgroundColor: color,
            child: Icon(icon,
                size: 20, color: Theme.of(context).colorScheme.onPrimary),
          ),
          title: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(
                            color: colors.text,
                            fontSize: 15,
                            fontWeight: FontWeight.w700)),
                    Text(summary,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: isDone ? colors.muted : colors.red,
                            fontSize: 13)),
                  ],
                ),
              ),
              if (onEdit != null)
                IconButton(
                  tooltip: 'Edit $title',
                  onPressed: onEdit,
                  style: IconButton.styleFrom(
                    backgroundColor: colors.tint(colors.primary),
                    foregroundColor: colors.primary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.edit, size: 18),
                ),
            ],
          ),
          children: children,
        ),
      ),
    );
  }
}
