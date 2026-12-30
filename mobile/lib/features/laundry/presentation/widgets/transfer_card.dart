import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/stock_transfer.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

class TransferCard extends StatelessWidget {
  final StockTransfer transfer;

  const TransferCard(this.transfer, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final unresolved =
        Get.find<LaundryController>().unresolvedMissing(transfer).length;
    return LaundryCard(
      onTap: () => Get.toNamed('/laundry/transfers/view/${transfer.id}'),
      borderColor: unresolved > 0 ? colors.red : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(transfer.from.label,
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    Icon(Icons.arrow_forward, size: 16, color: colors.muted),
                    Text(transfer.location,
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TransferPill(transfer),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${transfer.id}  ·  ${dateTime(transfer.sentAt)}  ·  '
            '${transfer.responsible}',
            style: TextStyle(color: colors.muted, fontSize: 13),
          ),
          const SizedBox(height: 10),
          Wrap(spacing: 16, runSpacing: 4, children: [
            Text('Sent ${transfer.sent}'),
            Text(transfer.isReceived
                ? 'Received ${transfer.received}'
                : 'Not counted yet'),
            if (transfer.hasMismatch)
              Text('Missing ${transfer.missing}',
                  style: TextStyle(
                      color: colors.red, fontWeight: FontWeight.w700)),
          ]),
        ],
      ),
    );
  }
}

class TransferPill extends StatelessWidget {
  final StockTransfer transfer;

  const TransferPill(this.transfer, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    if (!transfer.isReceived) return StatusPill('On the way', colors.violet);
    return transfer.hasMismatch
        ? StatusPill('Mismatch', colors.red)
        : StatusPill('Matched', colors.green);
  }
}
