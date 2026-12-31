import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_card.dart';

/// Dashboard of the salesman and the admin.
class LaundryDashboardView extends StatelessWidget {
  const LaundryDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final colors = LaundryColors.of(context);

    return Obx(() {
      final orders = controller.visibleOrders;
      final items = [for (final order in orders) ...order.items];
      int count(bool Function(ClothItem item) test) => items.where(test).length;
      int orderCount(OrderStatus status) =>
          orders.where((order) => order.status == status).length;

      final late = orders.where((order) => order.isLate).length;

      return LaundryList(bottomSpace: 96, children: [
        if (late > 0)
          NoticeBox(
              Icons.schedule,
              late == 1 ? '1 order is late' : '$late orders are late',
              colors.red,
              message: 'Past the tentative delivery date and not delivered.'),
        MetricGrid([
          Metric('Orders', '${orders.length}', Icons.receipt_long_outlined,
              colors.blue),
          Metric(
              'Customers',
              '${orders.map((order) => order.customer.id).toSet().length}',
              Icons.people_outline,
              colors.blue),
          Metric('Clothes', '${items.length}', Icons.checkroom_outlined,
              colors.blue),
          Metric('Tagged', '${count((item) => item.tagId != null)}',
              Icons.sell_outlined, colors.blue),
        ]),
        const SectionTitle('Where the clothes are'),
        LaundryCard(
          child: Column(children: [
            for (final (label, amount, color) in [
              (
                'With salesman or customer',
                count((item) =>
                    item.status == ClothStatus.orderCreated ||
                    item.status == ClothStatus.collected),
                colors.grey
              ),
              (
                'At shop',
                count((item) =>
                    item.status == ClothStatus.receivedAtShop ||
                    item.status == ClothStatus.tagged ||
                    item.status == ClothStatus.readyForDelivery),
                colors.blue
              ),
              (
                'On the way to factory',
                count((item) => item.status == ClothStatus.sentToFactory),
                colors.violet
              ),
              (
                'At factory',
                count((item) =>
                    item.status.isAtFactory ||
                    item.status == ClothStatus.completed),
                colors.violet
              ),
              (
                'Delivered',
                count((item) => item.status == ClothStatus.delivered),
                colors.green
              ),
            ])
              _StageBar(label, amount, items.length, color),
          ]),
        ),
        const SectionTitle('Progress'),
        MetricGrid([
          Metric('Completed', '${count((item) => item.status.isFinished)}',
              Icons.check_circle_outline, colors.green),
          Metric(
              'Incomplete',
              '${count((item) => !item.status.isFinished && !item.status.isIncident)}',
              Icons.timelapse,
              colors.amber),
          Metric('Lost', '${count((item) => item.status == ClothStatus.lost)}',
              Icons.help_outline, colors.red),
          Metric(
              'Damaged',
              '${count((item) => item.status == ClothStatus.damaged)}',
              Icons.report_outlined,
              colors.red),
          Metric(
              'Orders partly completed',
              '${orderCount(OrderStatus.partialCompletion)}',
              Icons.incomplete_circle,
              colors.amber),
          Metric(
              'Orders ready to deliver',
              '${orderCount(OrderStatus.readyForDelivery)}',
              Icons.local_mall_outlined,
              colors.green),
        ]),
        SectionTitle('Latest orders',
            action: 'See all', onAction: () => controller.tabIndex.value = 1),
        for (final order in orders.take(3)) OrderCard(order),
      ]);
    });
  }
}

class _StageBar extends StatelessWidget {
  final String label;
  final int count;
  final int total;
  final Color color;

  const _StageBar(this.label, this.count, this.total, this.color);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Column(
          children: [
            Row(children: [
              Expanded(child: Text(label)),
              Text('$count',
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: total == 0 ? 0 : count / total,
              color: color,
              backgroundColor: LaundryColors.of(context).border,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
          ],
        ),
      );
}
