import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Admin pages that do not fit in the bottom bar.
class MoreView extends StatelessWidget {
  const MoreView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final colors = LaundryColors.of(context);
    return LaundryList(children: [
      for (final (icon, title, subtitle, route) in [
        (
          Icons.report_outlined,
          'Lost and damaged',
          '${clothes(controller.incidents.length)} reported',
          '/laundry/incidents'
        ),
        (
          Icons.people_outline,
          'Customers',
          '${controller.customers.length} saved',
          '/laundry/customers'
        ),
        (
          Icons.sell_outlined,
          'Shop stock and tags',
          'Receive clothes and give them a Tag ID',
          '/laundry/shop'
        ),
        (
          Icons.tune,
          'Business rules',
          'Charges, delivery days and open questions',
          '/laundry/rules'
        ),
        (
          Icons.search,
          'Customer tracking page',
          'What customers see without logging in',
          '/track-order'
        ),
      ])
        LaundryCard(
          onTap: () => Get.toNamed(route),
          child: Row(
            children: [
              Icon(icon, color: colors.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700)),
                    Text(subtitle,
                        style: TextStyle(color: colors.muted, fontSize: 13)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.muted),
            ],
          ),
        ),
    ]);
  }
}
