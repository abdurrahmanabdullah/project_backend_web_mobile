import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_sheets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// One cloth in a list. With [onSelected] it also has a checkbox.
class ClothTile extends StatelessWidget {
  final ClothItem item;
  final bool isSelected;
  final ValueChanged<bool>? onSelected;
  final bool showOrder;

  const ClothTile(
    this.item, {
    super.key,
    this.isSelected = false,
    this.onSelected,
    this.showOrder = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return LaundryCard(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      borderColor: isSelected ? colors.primary : null,
      onTap: () => onSelected != null
          ? onSelected!(!isSelected)
          : showClothSheet(context, item.id),
      child: Row(
        children: [
          if (onSelected != null)
            Checkbox(
              value: isSelected,
              onChanged: (value) => onSelected!(value!),
            )
          else
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(clothIcon(item.clothType), color: colors.primary),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                if (showOrder)
                  Text(item.orderId,
                      style: TextStyle(color: colors.muted, fontSize: 13)),
                const SizedBox(height: 6),
                Wrap(spacing: 8, runSpacing: 6, children: [
                  ClothTag(item.tagId),
                  StatusPill.cloth(item.status, colors),
                ]),
              ],
            ),
          ),
          if (onSelected != null)
            IconButton(
              tooltip: 'Details',
              onPressed: () => showClothSheet(context, item.id),
              icon: Icon(Icons.info_outline, color: colors.muted),
            ),
        ],
      ),
    );
  }
}
