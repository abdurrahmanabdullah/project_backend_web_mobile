import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_card.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  final _controller = Get.find<LaundryController>();
  var _search = '';
  OrderStatus? _status;

  bool _matches(LaundryOrder order) =>
      (_status == null || order.status == _status) &&
      [
        order.id,
        order.customer.name,
        order.customer.mobile,
        ...order.items.map((item) => item.tagId ?? ''),
      ].any((text) => text.toLowerCase().contains(_search));

  @override
  Widget build(BuildContext context) => Obx(() {
        final all = _controller.visibleOrders;
        final statuses = [
          null,
          for (final status in OrderStatus.values)
            if (status == _status || all.any((order) => order.status == status))
              status,
        ];
        final orders = all.where(_matches).toList();

        return LaundryList(bottomSpace: 96, children: [
          TextField(
            onChanged: (value) =>
                setState(() => _search = value.trim().toLowerCase()),
            decoration: InputDecoration(
              hintText: 'Order ID, customer, mobile or tag',
              prefixIcon:
                  Icon(Icons.search, color: LaundryColors.of(context).muted),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ChoiceRow<OrderStatus?>(
              values: statuses,
              selected: _status,
              label: (status) => status?.label ?? 'All',
              onSelected: (status) => setState(() => _status = status),
            ),
          ),
          const SizedBox(height: 12),
          if (orders.isEmpty)
            const EmptyState(Icons.receipt_long_outlined, 'No orders found',
                'Try another search or status.'),
          for (final order in orders) OrderCard(order),
        ]);
      });
}
