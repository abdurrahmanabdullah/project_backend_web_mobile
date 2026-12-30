import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

class OrderCard extends StatelessWidget {
  final LaundryOrder order;

  const OrderCard(this.order, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final unpaid = order.charges.unpaid;
    return LaundryCard(
      onTap: () => Get.toNamed('/laundry/orders/view/${order.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(order.customer.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 8),
              StatusPill.order(order.status, colors),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${order.id}  ·  ${order.serviceType.label}  ·  '
            '${clothes(order.total)}',
            style: TextStyle(color: colors.muted, fontSize: 13),
          ),
          const SizedBox(height: 12),
          OrderProgress(order),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              runSpacing: 4,
              children: [
                Text(
                  'Due ${shortDate(order.tentativeDate)}'
                  '${order.isLate ? '  (late)' : ''}',
                  style: TextStyle(
                      color: order.isLate ? colors.red : colors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  unpaid > 0 ? '${money(unpaid)} unpaid' : 'Paid',
                  style: TextStyle(
                      color: unpaid > 0 ? colors.red : colors.green,
                      fontSize: 13,
                      fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
