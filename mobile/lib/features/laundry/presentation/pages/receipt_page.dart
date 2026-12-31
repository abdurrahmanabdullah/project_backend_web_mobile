import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_confirmation.dart';

/// Receipt on white paper, also in dark mode, because it is meant to print.
class ReceiptPage extends StatelessWidget {
  final String id;

  const ReceiptPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final order = Get.find<LaundryController>().order(id);
    return Scaffold(
      appBar: AppBar(title: const Text('Receipt'), actions: [
        if (order != null)
          IconButton(
            tooltip: 'Send on WhatsApp',
            onPressed: () => sendOrderConfirmation(context, order),
            icon: const Icon(Icons.send_outlined),
          ),
      ]),
      bottomNavigationBar: order == null
          ? null
          : BottomActions(children: [
              OutlinedButton(
                onPressed: () =>
                    Get.offNamed('/laundry/orders/view/${order.id}'),
                child: const Text('Open order'),
              ),
              ElevatedButton.icon(
                onPressed: () => showMessage(
                    context, 'Printing is not connected in this preview'),
                icon: const Icon(Icons.print_outlined),
                label: const Text('Print'),
              ),
            ]),
      body: order == null
          ? const EmptyState(Icons.receipt_outlined, 'Receipt not found',
              'The order may have been removed.')
          : LaundryList(children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: ClipPath(
                    clipper: _TornEdge(),
                    child:
                        ColoredBox(color: Colors.white, child: _Paper(order)),
                  ),
                ),
              ),
            ]),
    );
  }
}

class _Paper extends StatelessWidget {
  final LaundryOrder order;

  const _Paper(this.order);

  static const _ink = Color(0xFF17212B);
  static const _soft = Color(0xFF55636F);

  Widget _row(String label, String value,
          {bool isBold = false, Color? color}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(label,
                  style: TextStyle(
                      color: isBold ? _ink : _soft,
                      fontWeight: isBold ? FontWeight.w800 : null)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(value,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      color: color ?? _ink,
                      fontWeight: isBold ? FontWeight.w800 : FontWeight.w600)),
            ),
          ],
        ),
      );

  static const _line = Padding(
    padding: EdgeInsets.symmetric(vertical: 10),
    child: Divider(color: Color(0xFFB9C4CD), height: 1),
  );

  @override
  Widget build(BuildContext context) {
    final customer = order.customer;
    final charges = order.charges;
    const red = Color(0xFFBE1E2D);

    return DefaultTextStyle.merge(
      style: const TextStyle(color: _ink, fontSize: 13),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Laundry receipt',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(order.id,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            _line,
            _row('Order date', dateTime(order.orderDate)),
            _row('Tentative delivery', fullDate(order.tentativeDate),
                isBold: true),
            _row('Service', order.serviceType.label),
            _row('Salesman', order.salesman),
            _line,
            _row('Customer', customer.name),
            _row('Customer ID', customer.id),
            _row('Mobile', customer.mobile),
            _row('Address', customer.address),
            if (customer.floor.isNotEmpty) _row('Floor', customer.floor),
            if (customer.additionalAddress.isNotEmpty)
              _row('Additional address', customer.additionalAddress),
            _line,
            for (final line in order.lines) ...[
              _row('${line.quantity} × ${line.color} ${line.clothType}',
                  money(line.total),
                  isBold: true),
              Text(
                [
                  '${money(line.unitPrice)} each',
                  'damage charge ${money(line.damageCharge)}',
                  if (line.description1.isNotEmpty) line.description1,
                  if (line.description2.isNotEmpty) line.description2,
                  if (line.specialInstructions.isNotEmpty)
                    line.specialInstructions,
                ].join(', '),
                style: const TextStyle(color: _soft, fontSize: 12),
              ),
              const SizedBox(height: 6),
            ],
            _line,
            _row('Laundry charge', money(charges.laundry)),
            _row('Damage charge', money(charges.damage)),
            _row('Friday charge', money(charges.friday)),
            _row(
              '${order.serviceType.label} charge '
              '(${charges.servicePaid ? 'Paid' : 'Unpaid'})',
              money(charges.service),
              isBold: true,
              color: charges.servicePaid ? null : red,
            ),
            _line,
            _row('Total', money(charges.total), isBold: true),
            _row('Paid', money(charges.paid)),
            _row('Unpaid', money(charges.unpaid),
                isBold: true, color: charges.unpaid > 0 ? red : null),
            _row('Payment status', charges.status.label),
            _line,
            const Text(
              'Keep this receipt. Use the order ID or your mobile number to '
              'track your clothes.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _soft, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// Zigzag at the bottom, like paper torn off a receipt printer.
class _TornEdge extends CustomClipper<Path> {
  static const _tooth = 8.0;

  @override
  Path getClip(Size size) {
    final count = (size.width / (_tooth * 2)).round();
    final step = size.width / count / 2;
    final path = Path()..lineTo(0, size.height - _tooth);
    for (var i = 1; i <= count * 2; i++) {
      path.lineTo(step * i, i.isOdd ? size.height : size.height - _tooth);
    }
    return path
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(_TornEdge oldClipper) => false;
}
