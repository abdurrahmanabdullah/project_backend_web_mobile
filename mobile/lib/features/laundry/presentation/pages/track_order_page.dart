import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Customers look up their clothes here. Shows no name, address or phone.
class TrackOrderView extends StatefulWidget {
  const TrackOrderView({super.key});

  @override
  State<TrackOrderView> createState() => _TrackOrderViewState();
}

class _TrackOrderViewState extends State<TrackOrderView> {
  final _controller = Get.find<LaundryController>();
  final _text = TextEditingController();
  var _searched = '';

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _search([String? example]) {
    if (example != null) _text.text = example;
    FocusScope.of(context).unfocus();
    setState(() => _searched = _text.text);
  }

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Obx(() {
      final orders = _controller.isLoading.value
          ? const <LaundryOrder>[]
          : _controller.track(_searched);
      return LaundryList(children: [
        const SizedBox(height: 8),
        const Text('Where are my clothes?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text('Enter the order ID from your receipt, or your mobile number.',
            style: TextStyle(color: colors.muted)),
        const SizedBox(height: 16),
        TextField(
          controller: _text,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _search(),
          decoration: InputDecoration(
            labelText: 'Order ID or mobile number',
            prefixIcon: Icon(Icons.search, color: colors.muted),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: _search, child: const Text('Track')),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('Sample data:', style: TextStyle(color: colors.muted)),
            for (final example in const ['ORD-1003', '01700000101'])
              TextButton(
                  onPressed: () => _search(example), child: Text(example)),
          ],
        ),
        const SizedBox(height: 8),
        if (_searched.trim().isNotEmpty && orders.isEmpty)
          const EmptyState(Icons.search_off, 'No order found',
              'Check the order ID or mobile number and try again.'),
        for (final order in orders) _TrackingCard(order),
      ]);
    });
  }
}

class _TrackingCard extends StatelessWidget {
  final LaundryOrder order;

  const _TrackingCard(this.order);

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return LaundryCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(order.id,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w800)),
            ),
            StatusPill.order(order.status, colors),
          ]),
          const SizedBox(height: 16),
          OrderProgress(order),
          const Divider(),
          InfoRow('Tentative delivery', shortDate(order.tentativeDate),
              isBold: true),
          InfoRow('Order date', shortDate(order.orderDate)),
          InfoRow('Total clothes', '${order.total}'),
          InfoRow('Completed', '${order.completed}'),
          InfoRow('Incomplete', '${order.incomplete}'),
          InfoRow('Lost or damaged', '${order.lostOrDamaged}',
              color: order.lostOrDamaged > 0 ? colors.red : null),
          InfoRow('Payment', order.charges.status.label,
              color: colors.payment(order.charges.status)),
          if (order.charges.unpaid > 0)
            InfoRow('To pay', money(order.charges.unpaid)),
        ],
      ),
    );
  }
}

/// Public page, opened from the login page.
class TrackOrderPage extends StatelessWidget {
  const TrackOrderPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Track order')),
        body: const TrackOrderView(),
      );
}
