import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/stock_transfer.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/transfer_card.dart';

enum _Filter {
  all('All'),
  onTheWay('On the way'),
  mismatch('Mismatch'),
  matched('Matched');

  final String label;

  const _Filter(this.label);

  bool matches(StockTransfer transfer) => switch (this) {
        all => true,
        onTheWay => !transfer.isReceived,
        mismatch => transfer.hasMismatch,
        matched => transfer.isReceived && !transfer.hasMismatch,
      };
}

class TransfersView extends StatefulWidget {
  const TransfersView({super.key});

  @override
  State<TransfersView> createState() => _TransfersViewState();
}

class _TransfersViewState extends State<TransfersView> {
  final _controller = Get.find<LaundryController>();
  var _filter = _Filter.all;

  @override
  Widget build(BuildContext context) => Obx(() {
        final transfers = _controller.transfers.where(_filter.matches).toList();
        final from = _controller.canManageShop ? 'shop' : 'factory';
        return LaundryList(children: [
          ElevatedButton.icon(
            onPressed: () =>
                Get.toNamed('/laundry/transfers/create?from=$from'),
            icon: const Icon(Icons.local_shipping_outlined),
            label: const Text('New transfer'),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ChoiceRow(
              values: _Filter.values,
              selected: _filter,
              label: (filter) => filter.label,
              onSelected: (filter) => setState(() => _filter = filter),
            ),
          ),
          const SizedBox(height: 12),
          if (transfers.isEmpty)
            const EmptyState(Icons.local_shipping_outlined, 'No transfers',
                'Clothes sent between shop and factory appear here.'),
          for (final transfer in transfers) TransferCard(transfer),
        ]);
      });
}
