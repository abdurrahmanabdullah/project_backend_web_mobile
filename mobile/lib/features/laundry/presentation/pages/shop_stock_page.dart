import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Shop manager: receive clothes, tag them, send them on.
class ShopStockView extends StatelessWidget {
  const ShopStockView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final colors = LaundryColors.of(context);

    return Obx(() {
      final items = controller.allItems;
      int count(ClothStatus status) =>
          items.where((item) => item.status == status).length;
      List<LaundryOrder> ordersWith(bool Function(ClothItem item) test) =>
          controller.orders.where((order) => order.items.any(test)).toList();

      final arriving = ordersWith((item) =>
          item.status == ClothStatus.collected ||
          item.status == ClothStatus.orderCreated);
      final untagged =
          ordersWith((item) => item.status == ClothStatus.receivedAtShop);
      final toFactory =
          controller.transferable(StockLocation.shop, StockLocation.factory);

      return LaundryList(children: [
        MetricGrid([
          Metric(
              'To receive',
              '${count(ClothStatus.collected) + count(ClothStatus.orderCreated)}',
              Icons.move_to_inbox_outlined,
              colors.grey),
          Metric('Need a tag', '${count(ClothStatus.receivedAtShop)}',
              Icons.sell_outlined, colors.amber),
          Metric('Tagged, in shop', '${count(ClothStatus.tagged)}',
              Icons.inventory_2_outlined, colors.blue),
          Metric('Ready to deliver', '${count(ClothStatus.readyForDelivery)}',
              Icons.local_mall_outlined, colors.green),
        ]),
        if (toFactory.isNotEmpty)
          LaundryCard(
            color:
                Color.alphaBlend(colors.tint(colors.primary), colors.surface),
            borderColor: colors.primary,
            onTap: () => Get.toNamed('/laundry/transfers/create'),
            child: Row(
              children: [
                Icon(Icons.local_shipping_outlined, color: colors.primary),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                      '${clothes(toFactory.length)} tagged. '
                      'Send to the factory',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                Icon(Icons.chevron_right, color: colors.primary),
              ],
            ),
          ),
        const SectionTitle('To receive'),
        if (arriving.isEmpty)
          const EmptyState(Icons.move_to_inbox_outlined, 'Nothing to receive',
              'New and collected orders appear here.'),
        for (final order in arriving)
          _OrderAction(
            order,
            '${clothes(order.count((s) => s == ClothStatus.collected || s == ClothStatus.orderCreated))}, '
                '${order.serviceType.label.toLowerCase()}',
            'Receive',
            () {
              controller.receiveAtShop(
                  order.id, LaundryDummyDataSource.shops.first);
              showMessage(context, '${order.id} received');
            },
          ),
        const SectionTitle('Need a tag'),
        if (untagged.isEmpty)
          const EmptyState(Icons.sell_outlined, 'Everything is tagged',
              'Received clothes without a tag appear here.'),
        for (final order in untagged)
          _OrderAction(
            order,
            '${clothes(order.count((s) => s == ClothStatus.receivedAtShop))} '
                'without a tag',
            'Assign tags',
            () => Get.toNamed('/laundry/tags/${order.id}'),
          ),
      ]);
    });
  }
}

class _OrderAction extends StatelessWidget {
  final LaundryOrder order;
  final String subtitle;
  final String action;
  final VoidCallback onPressed;

  const _OrderAction(this.order, this.subtitle, this.action, this.onPressed);

  @override
  Widget build(BuildContext context) => LaundryCard(
        onTap: () => Get.toNamed('/laundry/orders/view/${order.id}'),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.customer.name,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text('${order.id}  ·  $subtitle',
                      style: TextStyle(
                          color: LaundryColors.of(context).muted,
                          fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 14)),
              onPressed: onPressed,
              child: Text(action),
            ),
          ],
        ),
      );
}

class ShopStockPage extends StatelessWidget {
  const ShopStockPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Shop stock and tags')),
        body: const ShopStockView(),
      );
}
