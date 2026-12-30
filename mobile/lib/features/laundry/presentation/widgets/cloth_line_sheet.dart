import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';

/// Form for one cloth line. Returns the line, or null when closed.
Future<ClothLine?> showClothLineSheet(BuildContext context,
        {ClothLine? line}) =>
    showModalBottomSheet<ClothLine>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (context) => _ClothLineForm(line),
    );

class _ClothLineForm extends StatefulWidget {
  final ClothLine? line;

  const _ClothLineForm(this.line);

  @override
  State<_ClothLineForm> createState() => _ClothLineFormState();
}

class _ClothLineFormState extends State<_ClothLineForm> {
  /// Usual price per type. It only fills the price field, which stays editable.
  static const _prices = {
    'Shirt': 50,
    'Pant': 60,
    'Saree': 180,
    'Suit': 300,
    'Bed Sheet': 80,
    'Blanket': 250,
    'Curtain': 120,
  };

  final _formKey = GlobalKey<FormState>();
  late var _type = widget.line?.clothType ?? _prices.keys.first;
  late var _quantity = widget.line?.quantity ?? 1;
  late final _color = TextEditingController(text: widget.line?.color);
  late final _price = TextEditingController(
      text: _number(widget.line?.unitPrice ?? _prices[_type]!));
  late final _damage = TextEditingController(
      text: _number(
          widget.line?.damageCharge ?? LaundryRules.defaultDamageCharge));
  late final _description1 =
      TextEditingController(text: widget.line?.description1);
  late final _description2 =
      TextEditingController(text: widget.line?.description2);
  late final _instructions =
      TextEditingController(text: widget.line?.specialInstructions);

  static String _number(num value) =>
      value % 1 == 0 ? value.toStringAsFixed(0) : '$value';

  @override
  void dispose() {
    for (final field in [
      _color,
      _price,
      _damage,
      _description1,
      _description2,
      _instructions
    ]) {
      field.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      ClothLine(
        clothType: _type,
        quantity: _quantity,
        color: _color.text.trim(),
        unitPrice: double.parse(_price.text),
        damageCharge: double.parse(_damage.text),
        description1: _description1.text.trim(),
        description2: _description2.text.trim(),
        specialInstructions: _instructions.text.trim(),
      ),
    );
  }

  String? _validAmount(String? value) {
    final amount = double.tryParse(value ?? '');
    return amount == null || amount < 0 ? 'Enter an amount' : null;
  }

  Widget _field(TextEditingController field, String label,
          {String? Function(String?)? validator, bool isAmount = false}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(
          controller: field,
          validator: isAmount ? _validAmount : validator,
          keyboardType: isAmount ? TextInputType.number : null,
          onChanged: isAmount ? (_) => setState(() {}) : null,
          decoration: InputDecoration(
              labelText: label, suffixText: isAmount ? 'TK' : null),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final total = _quantity * (double.tryParse(_price.text) ?? 0.0);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.line == null ? 'Add clothes' : 'Edit clothes',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            ChoiceRow(
              values: {..._prices.keys, _type}.toList(),
              selected: _type,
              label: (type) => type,
              onSelected: (type) => setState(() {
                _type = type;
                _price.text = _number(_prices[type] ?? 0);
              }),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                    child: Text('Quantity',
                        style: TextStyle(fontWeight: FontWeight.w700))),
                IconButton.outlined(
                  tooltip: 'One less',
                  onPressed:
                      _quantity > 1 ? () => setState(() => _quantity--) : null,
                  icon: const Icon(Icons.remove),
                ),
                SizedBox(
                  width: 48,
                  child: Text('$_quantity',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w800)),
                ),
                IconButton.outlined(
                  tooltip: 'One more',
                  onPressed: () => setState(() => _quantity++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _field(_color, 'Color',
                validator: (value) =>
                    (value ?? '').trim().isEmpty ? 'Enter the color' : null),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _field(_price, 'Unit price', isAmount: true)),
                const SizedBox(width: 12),
                Expanded(
                    child: _field(_damage, 'Damage charge', isAmount: true)),
              ],
            ),
            _field(_description1, 'Description 1'),
            _field(_description2, 'Description 2'),
            _field(_instructions, 'Special instructions'),
            InfoRow('Total for these clothes', money(total),
                isBold: true, color: colors.primary),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _save,
              child: Text(widget.line == null ? 'Add to order' : 'Save'),
            ),
          ],
        ),
      ),
    );
  }
}
