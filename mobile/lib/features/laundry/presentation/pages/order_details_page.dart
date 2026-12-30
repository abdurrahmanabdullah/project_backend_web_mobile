import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/charge_breakdown.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/cloth_tile.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_sheets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

class OrderDetailsPage extends StatelessWidget {
  final String id;

  const OrderDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final colors = LaundryColors.of(context);

    return Obx(() {
      final order = controller.order(id);
      if (order == null) {
        return Scaffold(
          appBar: AppBar(title: Text(id)),
          body: const EmptyState(Icons.receipt_long_outlined, 'Order not found',
              'It may have been removed.'),
        );
      }
      final customer = order.customer;
      final actions = _actions(context, controller, order);

      return Scaffold(
        appBar: AppBar(
          title: Text(order.id),
          actions: [
            IconButton(
              tooltip: 'Receipt',
              onPressed: () => Get.toNamed('/laundry/receipt/${order.id}'),
              icon: const Icon(Icons.receipt_outlined),
            ),
          ],
        ),
        bottomNavigationBar:
            actions.isEmpty ? null : BottomActions(children: actions),
        body: LaundryList(children: [
          LaundryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(spacing: 8, runSpacing: 8, children: [
                  StatusPill.order(order.status, colors),
                  StatusPill.payment(order.charges.status, colors),
                  if (order.isLate) StatusPill('Late', colors.red),
                ]),
                const SizedBox(height: 14),
                OrderProgress(order),
                const Divider(),
                InfoRow('Order date', dateTime(order.orderDate)),
                InfoRow('Tentative delivery', shortDate(order.tentativeDate)),
                if (controller.canSell && order.status != OrderStatus.delivered)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => _changeDate(context, controller, order),
                      icon: const Icon(Icons.edit_calendar_outlined, size: 18),
                      label: const Text('Change date'),
                    ),
                  ),
                InfoRow('Service', order.serviceType.label),
                InfoRow(
                    order.serviceType == ServiceType.pickUp
                        ? 'Pick-up place'
                        : 'Drop-off place',
                    order.serviceLocation),
                InfoRow('Salesman', order.salesman),
              ],
            ),
          ),
          const SectionTitle('Customer'),
          LaundryCard(
            child: Column(children: [
              InfoRow('Name', customer.name),
              InfoRow('Customer ID', customer.id),
              InfoRow('Mobile', customer.mobile),
              InfoRow('Address', customer.fullAddress),
            ]),
          ),
          SectionTitle('Clothes (${order.total})',
              action: controller.canManageShop && _canTag(order)
                  ? 'Assign tags'
                  : null,
              onAction: () => Get.toNamed('/laundry/tags/${order.id}')),
          for (final item in order.items) ClothTile(item),
          const SectionTitle('Charges'),
          LaundryCard(child: ChargeBreakdown(order.charges, order.serviceType)),
        ]),
      );
    });
  }

  static bool _canTag(LaundryOrder order) => order.items.any((item) =>
      item.tagId == null &&
      !item.status.isIncident &&
      item.status.index >= ClothStatus.receivedAtShop.index);

  List<Widget> _actions(
      BuildContext context, LaundryController controller, LaundryOrder order) {
    int count(ClothStatus status) => order.count((s) => s == status);
    final ready = count(ClothStatus.readyForDelivery);
    final isAllReady = order.status == OrderStatus.readyForDelivery;
    final canDeliver = controller.canSell &&
        ready > 0 &&
        (isAllReady || order.rules.deliverInParts);

    return [
      if (controller.canSell && order.charges.unpaid > 0)
        OutlinedButton(
          onPressed: () async {
            if (await showPaymentSheet(context, order) == true &&
                context.mounted) {
              showMessage(context, 'Payment saved');
            }
          },
          child: const Text('Collect payment'),
        ),
      if (controller.canSell && count(ClothStatus.orderCreated) > 0)
        ElevatedButton(
          onPressed: () {
            controller.setStatus([
              for (final item in order.items)
                if (item.status == ClothStatus.orderCreated) item.id
            ], ClothStatus.collected);
            showMessage(context, 'Marked as collected');
          },
          child: const Text('Mark collected'),
        )
      else if (canDeliver)
        ElevatedButton(
          onPressed: () => showMessage(
              context, '${clothes(controller.deliver(order.id))} delivered'),
          child: Text(isAllReady ? 'Deliver' : 'Deliver $ready ready'),
        ),
    ];
  }

  Future<void> _changeDate(BuildContext context, LaundryController controller,
      LaundryOrder order) async {
    final date = await showDatePicker(
      context: context,
      initialDate: order.tentativeDate,
      firstDate: DateUtils.dateOnly(order.orderDate),
      lastDate: DateTime(order.orderDate.year + 1),
    );
    if (date != null) controller.changeDeliveryDate(order.id, date);
  }
}
