import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/stock_transfer.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/cloth_tile.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_sheets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/transfer_card.dart';

/// Count the clothes that arrived and sort out what is missing.
class TransferDetailsPage extends StatefulWidget {
  final String id;

  const TransferDetailsPage({super.key, required this.id});

  @override
  State<TransferDetailsPage> createState() => _TransferDetailsPageState();
}

class _TransferDetailsPageState extends State<TransferDetailsPage> {
  final _controller = Get.find<LaundryController>();
  final _arrived = <String>{};

  bool _canReceive(StockTransfer transfer) =>
      transfer.to == StockLocation.factory
          ? _controller.canManageFactory
          : _controller.canManageShop;

  Future<void> _receive(StockTransfer transfer) async {
    final missing = transfer.sent - _arrived.length;
    if (missing > 0) {
      final isSure = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('${clothes(missing)} missing'),
          content: Text('Sent ${transfer.sent}, arrived ${_arrived.length}. '
              'The transfer will be marked as a mismatch.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Count again')),
            TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Save count')),
          ],
        ),
      );
      if (isSure != true || !mounted) return;
    }
    _controller.receiveTransfer(transfer.id, {..._arrived});
    showMessage(context, 'Count saved');
  }

  @override
  Widget build(BuildContext context) => Obx(() {
        final transfer = _controller.transfer(widget.id);
        if (transfer == null) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.id)),
            body: const EmptyState(Icons.local_shipping_outlined,
                'Transfer not found', 'It may have been removed.'),
          );
        }
        final canCount = !transfer.isReceived && _canReceive(transfer);
        final items = [
          for (final id in transfer.itemIds)
            if (_controller.item(id) case final item?) item
        ];
        final missing = _controller.unresolvedMissing(transfer);
        final isAll = _arrived.length == items.length;

        return Scaffold(
          appBar: AppBar(title: Text(transfer.id)),
          bottomNavigationBar: canCount
              ? BottomActions(children: [
                  ElevatedButton(
                    onPressed: () => _receive(transfer),
                    child: Text('Save count: ${_arrived.length} of '
                        '${transfer.sent} arrived'),
                  ),
                ])
              : null,
          body: LaundryList(children: [
            _counts(context, transfer),
            LaundryCard(
              child: Column(children: [
                InfoRow('From', transfer.from.label),
                InfoRow('To', transfer.location),
                InfoRow('Responsible', transfer.responsible),
                InfoRow('Sent', dateTime(transfer.sentAt)),
                InfoRow(
                    'Received',
                    transfer.isReceived
                        ? dateTime(transfer.receivedAt!)
                        : 'On the way'),
              ]),
            ),
            if (missing.isNotEmpty) ...[
              const SectionTitle('Missing clothes'),
              for (final item in missing) _missingCard(context, transfer, item),
            ],
            SectionTitle(
              canCount ? 'Tick what arrived' : 'All clothes in this transfer',
              action: canCount ? (isAll ? 'Clear all' : 'All arrived') : null,
              onAction: () => setState(() => isAll
                  ? _arrived.clear()
                  : _arrived.addAll(items.map((item) => item.id))),
            ),
            for (final item in items)
              ClothTile(
                item,
                showOrder: true,
                isSelected: _arrived.contains(item.id) && canCount,
                onSelected: canCount
                    ? (isOn) => setState(() =>
                        isOn ? _arrived.add(item.id) : _arrived.remove(item.id))
                    : null,
              ),
          ]),
        );
      });

  Widget _counts(BuildContext context, StockTransfer transfer) {
    final colors = LaundryColors.of(context);
    Widget number(String label, String value, [Color? color]) => Expanded(
          child: Column(children: [
            Text(value,
                style: TextStyle(
                    color: color, fontSize: 24, fontWeight: FontWeight.w800)),
            Text(label, style: TextStyle(color: colors.muted, fontSize: 13)),
          ]),
        );
    TextStyle sign() => TextStyle(color: colors.muted, fontSize: 20);

    return LaundryCard(
      borderColor: transfer.hasMismatch ? colors.red : null,
      child: Column(children: [
        TransferPill(transfer),
        const SizedBox(height: 12),
        Row(children: [
          number('Sent', '${transfer.sent}'),
          Text('−', style: sign()),
          number(
              'Received', transfer.isReceived ? '${transfer.received}' : '?'),
          Text('=', style: sign()),
          number('Missing', transfer.isReceived ? '${transfer.missing}' : '?',
              transfer.hasMismatch ? colors.red : null),
        ]),
      ]),
    );
  }

  Widget _missingCard(
      BuildContext context, StockTransfer transfer, ClothItem item) {
    return LaundryCard(
      borderColor: LaundryColors.of(context).red,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: Text('${item.name}, ${item.orderId}',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            ClothTag(item.tagId),
          ]),
          if (_canReceive(transfer)) ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    _controller.receiveTransfer(transfer.id, {item.id});
                    showMessage(context, '${item.name} received');
                  },
                  child: const Text('Found it'),
                ),
              ),
              if (_controller.canReportIncident) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        foregroundColor: LaundryColors.of(context).red),
                    onPressed: () => showIncidentSheet(context, item),
                    child: const Text('Report'),
                  ),
                ),
              ],
            ]),
          ],
        ],
      ),
    );
  }
}
