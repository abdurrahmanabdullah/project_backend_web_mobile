import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/cloth_tile.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

class CreateTransferPage extends StatefulWidget {
  final StockLocation initialFrom;

  const CreateTransferPage({super.key, this.initialFrom = StockLocation.shop});

  @override
  State<CreateTransferPage> createState() => _CreateTransferPageState();
}

class _CreateTransferPageState extends State<CreateTransferPage> {
  final _controller = Get.find<LaundryController>();
  late final _responsible = TextEditingController(text: _controller.staffName);
  final _selected = <String>{};
  late var _from = widget.initialFrom;
  late var _location = _locations.first;
  var _includeUntagged = false;

  StockLocation get _to => _from == StockLocation.factory
      ? StockLocation.shop
      : StockLocation.factory;

  List<StockLocation> get _sources => [
        if (_controller.canManageShop) ...[
          StockLocation.shop,
          StockLocation.salesman
        ],
        if (_controller.canManageFactory) StockLocation.factory,
      ];

  List<String> get _locations {
    final all = _to == StockLocation.shop
        ? LaundryDummyDataSource.shops
        : LaundryDummyDataSource.factories;
    return _controller.rules.value.multipleLocations ? all : [all.first];
  }

  @override
  void dispose() {
    _responsible.dispose();
    super.dispose();
  }

  void _save() {
    final problem = _selected.isEmpty
        ? 'Choose the clothes to send'
        : _responsible.text.trim().isEmpty
            ? 'Enter who is responsible'
            : null;
    if (problem != null) {
      showMessage(context, problem);
      return;
    }
    final transfer = _controller.createTransfer(
      from: _from,
      to: _to,
      location: _location,
      responsible: _responsible.text.trim(),
      itemIds: {..._selected},
    );
    showMessage(
        context, '${transfer.id}: ${clothes(transfer.sent)} on the way');
    Get.offNamed('/laundry/transfers/view/${transfer.id}');
  }

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final items =
        _controller.transferable(_from, _to, includeUntagged: _includeUntagged);
    final isAll = items.isNotEmpty && _selected.length == items.length;

    return Scaffold(
      appBar: AppBar(title: const Text('New transfer')),
      bottomNavigationBar: BottomActions(children: [
        ElevatedButton(
          onPressed: _save,
          child: Text(
              _selected.isEmpty ? 'Send' : 'Send ${clothes(_selected.length)}'),
        ),
      ]),
      body: LaundryList(children: [
        const SectionTitle('From'),
        ChoiceRow(
          values: _sources,
          selected: _from,
          label: (from) => switch (from) {
            StockLocation.salesman => 'Salesman, straight to factory',
            StockLocation.shop => 'Shop to factory',
            StockLocation.factory => 'Factory to shop',
          },
          onSelected: (from) => setState(() {
            _from = from;
            _location = _locations.first;
            _selected.clear();
          }),
        ),
        const SectionTitle('To'),
        ChoiceRow(
          values: _locations,
          selected: _location,
          label: (location) => location,
          onSelected: (value) => setState(() => _location = value),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _responsible,
          decoration: const InputDecoration(labelText: 'Responsible person'),
        ),
        if (_from == StockLocation.shop)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _includeUntagged,
            onChanged: (value) => setState(() {
              _includeUntagged = value;
              _selected.clear();
            }),
            title: const Text('Also show clothes without a tag'),
          ),
        SectionTitle(
          'Clothes (${items.length})',
          action: items.isEmpty ? null : (isAll ? 'Clear all' : 'Select all'),
          onAction: () => setState(() => isAll
              ? _selected.clear()
              : _selected.addAll(items.map((item) => item.id))),
        ),
        if (items.any((item) => item.tagId == null))
          NoticeBox(
              Icons.sell_outlined, 'Some clothes have no tag', colors.amber,
              message: 'They can go to the factory, but are harder to find '
                  'when something is missing.'),
        if (items.isEmpty)
          EmptyState(
              Icons.checkroom_outlined,
              'Nothing to send',
              switch (_from) {
                StockLocation.shop => 'Tag received clothes first.',
                StockLocation.salesman => 'No collected clothes are waiting.',
                StockLocation.factory => 'No completed clothes are waiting.',
              }),
        for (final item in items)
          ClothTile(
            item,
            showOrder: true,
            isSelected: _selected.contains(item.id),
            onSelected: (isOn) => setState(() =>
                isOn ? _selected.add(item.id) : _selected.remove(item.id)),
          ),
      ]),
    );
  }
}
