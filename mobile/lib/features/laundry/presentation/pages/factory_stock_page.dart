import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/cloth_tile.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/transfer_card.dart';

/// Factory manager: stock counts and processing.
class FactoryStockView extends StatefulWidget {
  const FactoryStockView({super.key});

  @override
  State<FactoryStockView> createState() => _FactoryStockViewState();
}

class _FactoryStockViewState extends State<FactoryStockView> {
  final _controller = Get.find<LaundryController>();
  final _selected = <String>{};
  var _filter = ClothStatus.factoryReceived;

  void _setStatus(ClothStatus status) {
    _controller.setStatus(_selected, status);
    showMessage(context, '${clothes(_selected.length)}: ${status.label}');
    setState(_selected.clear);
  }

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Obx(() {
      final transfers = _controller.transfers
          .where((transfer) => transfer.to == StockLocation.factory)
          .toList();
      final arrivedIds = {
        for (final transfer in transfers) ...transfer.receivedIds
      };
      final arrived = _controller.allItems
          .where((item) => arrivedIds.contains(item.id))
          .toList();
      int count(bool Function(ClothStatus status) test) =>
          arrived.where((item) => test(item.status)).length;

      final sent = transfers.fold(0, (sum, transfer) => sum + transfer.sent);
      final missing =
          transfers.fold(0, (sum, transfer) => sum + transfer.missing);
      final toCheck = transfers
          .where((transfer) =>
              !transfer.isReceived ||
              _controller.unresolvedMissing(transfer).isNotEmpty)
          .toList();
      final items = arrived.where((item) => item.status == _filter).toList();
      final canWork = _controller.canManageFactory;

      return Column(
        children: [
          Expanded(
            child: LaundryList(children: [
              MetricGrid([
                Metric('Sent', '$sent', Icons.outbox_outlined, colors.violet),
                Metric('Received', '${arrived.length}',
                    Icons.move_to_inbox_outlined, colors.violet),
                Metric('Missing', '$missing', Icons.help_outline,
                    missing > 0 ? colors.red : colors.grey),
                Metric('Damaged', '${count((s) => s == ClothStatus.damaged)}',
                    Icons.report_outlined, colors.red),
                Metric(
                    'Processing',
                    '${count((s) => s == ClothStatus.processing)}',
                    Icons.local_laundry_service_outlined,
                    colors.blue),
                Metric('Completed', '${count((s) => s.isFinished)}',
                    Icons.check_circle_outline, colors.green),
                Metric('Remaining', '${count((s) => s.isAtFactory)}',
                    Icons.timelapse, colors.amber),
                Metric('Lost', '${count((s) => s == ClothStatus.lost)}',
                    Icons.search_off, colors.red),
              ]),
              if (toCheck.isNotEmpty) ...[
                const SectionTitle('Needs checking'),
                for (final transfer in toCheck) TransferCard(transfer),
              ],
              const SectionTitle('Clothes at the factory'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ChoiceRow(
                  values: const [
                    ClothStatus.factoryReceived,
                    ClothStatus.processing,
                    ClothStatus.incomplete,
                    ClothStatus.completed,
                  ],
                  selected: _filter,
                  label: (status) =>
                      '${status.label} (${count((s) => s == status)})',
                  onSelected: (status) => setState(() {
                    _filter = status;
                    _selected.clear();
                  }),
                ),
              ),
              const SizedBox(height: 12),
              if (items.isEmpty)
                EmptyState(Icons.checkroom_outlined, 'No clothes here',
                    'Nothing has the status ${_filter.label}.'),
              for (final item in items)
                ClothTile(
                  item,
                  showOrder: true,
                  isSelected: _selected.contains(item.id),
                  onSelected: !canWork || _filter == ClothStatus.completed
                      ? null
                      : (isOn) => setState(() => isOn
                          ? _selected.add(item.id)
                          : _selected.remove(item.id)),
                ),
              if (_filter == ClothStatus.completed &&
                  _controller
                      .transferable(StockLocation.factory, StockLocation.shop)
                      .isNotEmpty)
                OutlinedButton.icon(
                  onPressed: () =>
                      Get.toNamed('/laundry/transfers/create?from=factory'),
                  icon: const Icon(Icons.local_shipping_outlined),
                  label: const Text('Send back to the shop'),
                ),
            ]),
          ),
          if (_selected.isNotEmpty)
            BottomActions(children: [
              if (_filter == ClothStatus.processing)
                OutlinedButton(
                  onPressed: () => _setStatus(ClothStatus.incomplete),
                  child: const Text('Incomplete'),
                )
              else
                OutlinedButton(
                  onPressed: () => setState(_selected.clear),
                  child: const Text('Clear'),
                ),
              ElevatedButton(
                onPressed: () => _setStatus(_filter == ClothStatus.processing
                    ? ClothStatus.completed
                    : ClothStatus.processing),
                child: Text(_filter == ClothStatus.processing
                    ? 'Complete ${_selected.length}'
                    : 'Process ${_selected.length}'),
              ),
            ]),
        ],
      );
    });
  }
}
