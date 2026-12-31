import 'package:flutter/material.dart';

import 'package:flutterbase/core/services/whatsapp_service.dart';
import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

String orderConfirmationText(LaundryOrder order) {
  final charges = order.charges;
  return [
    '*White Plus Plus*',
    'Order confirmed: *${order.id}*',
    '',
    'Customer: ${order.customer.name}',
    'Mobile: ${order.customer.mobile}',
    'Service: ${order.serviceType.label}',
    '',
    for (final line in order.lines)
      '${line.quantity} × ${line.color} ${line.clothType}: '
          '${money(line.total)}',
    '',
    'Total: ${money(charges.total)}',
    'Paid: ${money(charges.paid)}',
    'Unpaid: ${money(charges.unpaid)}',
    'Tentative delivery: ${fullDate(order.tentativeDate)}',
  ].join('\n');
}

/// Opens WhatsApp with the confirmation, ready to send.
Future<void> sendOrderConfirmation(
    BuildContext context, LaundryOrder order) async {
  final messenger = ScaffoldMessenger.of(context);
  final isOpen = await WhatsAppService.open(
      AppConfig.orderWhatsAppNumber, orderConfirmationText(order));
  if (isOpen) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
        content: Text('${order.id} created, but WhatsApp could not open')));
}
