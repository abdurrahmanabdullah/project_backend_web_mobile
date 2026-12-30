import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Gives every cloth of an order its own Tag ID.
class AssignTagsPage extends StatefulWidget {
  final String orderId;

  const AssignTagsPage({super.key, required this.orderId});

  @override
  State<AssignTagsPage> createState() => _AssignTagsPageState();
}

class _AssignTagsPageState extends State<AssignTagsPage> {
  final _controller = Get.find<LaundryController>();
  final _formKey = GlobalKey<FormState>();
  late final _fields = {
    for (final item in _untagged) item: TextEditingController()
  };

  List<ClothItem> get _untagged => [
        for (final item
            in _controller.order(widget.orderId)?.items ?? const <ClothItem>[])
          if (item.tagId == null &&
              !item.status.isIncident &&
              item.status.index >= ClothStatus.receivedAtShop.index)
            item
      ];

  @override
  void dispose() {
    for (final field in _fields.values) {
      field.dispose();
    }
    super.dispose();
  }

  void _fill() {
    var number = _controller.nextTagNumber;
    for (final field in _fields.values) {
      if (field.text.trim().isEmpty) field.text = 'TAG-${number++}';
    }
    _formKey.currentState!.validate();
  }

  String? _validate(ClothItem item, String? value) {
    final tag = (value ?? '').trim().toUpperCase();
    if (tag.isEmpty) return 'Enter a Tag ID';
    final isTwice = _fields.entries.any((entry) =>
        entry.key != item && entry.value.text.trim().toUpperCase() == tag);
    if (isTwice) return 'Used twice on this page';
    if (_controller.isTagUsed(tag)) return 'Another cloth has this tag';
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    _controller.assignTags({
      for (final MapEntry(:key, :value) in _fields.entries) key.id: value.text
    });
    showMessage(context, '${clothes(_fields.length)} tagged');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Tags for ${widget.orderId}')),
      bottomNavigationBar: _fields.isEmpty
          ? null
          : BottomActions(children: [
              OutlinedButton(
                  onPressed: _fill, child: const Text('Fill in tags')),
              ElevatedButton(onPressed: _save, child: const Text('Save tags')),
            ]),
      body: Form(
        key: _formKey,
        child: LaundryList(children: [
          if (_fields.isEmpty)
            const EmptyState(Icons.sell_outlined, 'Everything is tagged',
                'No cloth in this order needs a tag.')
          else
            NoticeBox(
                Icons.sell_outlined, 'One tag for each cloth', colors.primary,
                message: 'Type the number on the tag, or fill in the next '
                    'free numbers.'),
          for (final MapEntry(key: item, value: field) in _fields.entries)
            LaundryCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [
                    Icon(clothIcon(item.clothType), color: colors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(item.name,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: field,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(labelText: 'Tag ID'),
                    validator: (value) => _validate(item, value),
                  ),
                ],
              ),
            ),
        ]),
      ),
    );
  }
}
