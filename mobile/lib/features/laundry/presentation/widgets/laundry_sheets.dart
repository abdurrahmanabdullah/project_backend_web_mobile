import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

Future<T?> _showSheet<T>(BuildContext context, Widget child) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (context) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            20, 0, 20, 24 + MediaQuery.viewInsetsOf(context).bottom),
        child: child,
      ),
    );

const _titleStyle = TextStyle(fontSize: 18, fontWeight: FontWeight.w800);

/// Tag, status and full history of one cloth.
Future<void> showClothSheet(BuildContext context, String itemId) =>
    _showSheet(context, _ClothSheet(itemId));

class _ClothSheet extends StatelessWidget {
  final String itemId;

  const _ClothSheet(this.itemId);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final colors = LaundryColors.of(context);

    return Obx(() {
      final item = controller.item(itemId)!;
      final line = controller.order(item.orderId)!.lines[item.lineIndex];
      final canReport = controller.canReportIncident &&
          !item.status.isIncident &&
          item.status != ClothStatus.delivered &&
          item.status != ClothStatus.orderCreated;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(item.name, style: _titleStyle),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            ClothTag(item.tagId),
            StatusPill.cloth(item.status, colors),
          ]),
          const SizedBox(height: 12),
          InfoRow('Order', item.orderId),
          if (line.description1.isNotEmpty)
            InfoRow('Description 1', line.description1),
          if (line.description2.isNotEmpty)
            InfoRow('Description 2', line.description2),
          if (line.specialInstructions.isNotEmpty)
            InfoRow('Special instructions', line.specialInstructions),
          const SectionTitle('Status history'),
          for (final (index, change) in item.history.reversed.indexed)
            _HistoryRow(change, isLast: index == item.history.length - 1),
          if (canReport) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: colors.red),
              onPressed: () => showIncidentSheet(context, item),
              icon: const Icon(Icons.report_outlined),
              label: const Text('Report lost or damaged'),
            ),
          ],
        ],
      );
    });
  }
}

class _HistoryRow extends StatelessWidget {
  final StatusChange change;
  final bool isLast;

  const _HistoryRow(this.change, {required this.isLast});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              const SizedBox(height: 4),
              CircleAvatar(
                  radius: 5, backgroundColor: colors.cloth(change.status)),
              if (!isLast)
                Expanded(child: Container(width: 2, color: colors.border)),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(change.status.label,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text(
                    [
                      dateTime(change.at),
                      change.by,
                      if (change.note.isNotEmpty) change.note,
                    ].join('  ·  '),
                    style: TextStyle(color: colors.muted, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<bool?> showIncidentSheet(BuildContext context, ClothItem item) =>
    _showSheet<bool>(context, _IncidentSheet(item));

class _IncidentSheet extends StatefulWidget {
  final ClothItem item;

  const _IncidentSheet(this.item);

  @override
  State<_IncidentSheet> createState() => _IncidentSheetState();
}

class _IncidentSheetState extends State<_IncidentSheet> {
  final _controller = Get.find<LaundryController>();
  final _formKey = GlobalKey<FormState>();
  final _reason = TextEditingController();
  var _type = ClothStatus.damaged;
  late var _department = widget.item.status.isAtFactory ? 'Factory' : 'Shop';

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    _controller.reportIncident(widget.item, _type,
        reason: _reason.text.trim(), department: _department);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Report ${widget.item.name}', style: _titleStyle),
          const SizedBox(height: 8),
          Align(
              alignment: Alignment.centerLeft,
              child: ClothTag(widget.item.tagId)),
          const SectionTitle('What happened?'),
          ChoiceRow(
            values: const [ClothStatus.damaged, ClothStatus.lost],
            selected: _type,
            label: (type) => type.label,
            onSelected: (type) => setState(() => _type = type),
          ),
          const SectionTitle('Responsible department'),
          ChoiceRow(
            values: const ['Shop', 'Factory', 'Delivery'],
            selected: _department,
            label: (department) => department,
            onSelected: (value) => setState(() => _department = value),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _reason,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'Reason'),
            validator: (value) =>
                (value ?? '').trim().isEmpty ? 'Enter the reason' : null,
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _save, child: const Text('Save report')),
        ],
      ),
    );
  }
}

Future<bool?> showPaymentSheet(BuildContext context, LaundryOrder order) =>
    _showSheet<bool>(context, _PaymentSheet(order));

class _PaymentSheet extends StatefulWidget {
  final LaundryOrder order;

  const _PaymentSheet(this.order);

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  late final _charges = widget.order.charges;
  late final _hasService = _charges.service > 0 && !_charges.servicePaid;
  late final _amount = TextEditingController(
      text: _charges.otherUnpaid > 0
          ? _charges.otherUnpaid.toStringAsFixed(0)
          : '0');
  late var _payService = _hasService;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  double get _value => double.tryParse(_amount.text) ?? 0;

  double get _total => _value + (_payService ? _charges.service : 0);

  @override
  Widget build(BuildContext context) => Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Collect payment', style: _titleStyle),
            const SizedBox(height: 8),
            InfoRow('Unpaid now', money(_charges.unpaid)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _amount,
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                  labelText: 'Laundry and other charges', suffixText: 'TK'),
              validator: (value) {
                final amount = double.tryParse(value ?? '');
                if (amount == null || amount < 0) return 'Enter an amount';
                if (amount > _charges.otherUnpaid) {
                  return 'The most you can collect is '
                      '${money(_charges.otherUnpaid)}';
                }
                return null;
              },
            ),
            if (_hasService)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _payService,
                onChanged: (value) => setState(() => _payService = value!),
                title: Text('${widget.order.serviceType.label} charge, '
                    '${money(_charges.service)}'),
              ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _total <= 0
                  ? null
                  : () {
                      if (!_formKey.currentState!.validate()) return;
                      Get.find<LaundryController>().collectPayment(
                          widget.order.id,
                          amount: _value,
                          servicePaid: _payService);
                      Navigator.pop(context, true);
                    },
              child: Text('Collect ${money(_total)}'),
            ),
          ],
        ),
      );
}

/// Lets the same login preview every role until the backend has them.
Future<void> showRoleSheet(BuildContext context) => _showSheet(
      context,
      Builder(builder: (context) {
        final controller = Get.find<LaundryController>();
        final colors = LaundryColors.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('View as', style: _titleStyle),
            const SizedBox(height: 4),
            Text(
                'For the design preview only. Each person will see just '
                'their own role.',
                style: TextStyle(color: colors.muted)),
            const SizedBox(height: 8),
            for (final role in LaundryRole.values)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(roleIcon(role), color: colors.primary),
                title: Text(role.label,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: controller.role.value == role
                    ? Icon(Icons.check_circle, color: colors.primary)
                    : null,
                onTap: () {
                  controller.changeRole(role);
                  Navigator.pop(context);
                },
              ),
          ],
        );
      }),
    );

IconData roleIcon(LaundryRole role) => switch (role) {
      LaundryRole.admin => Icons.shield_outlined,
      LaundryRole.salesman => Icons.storefront_outlined,
      LaundryRole.shopManager => Icons.sell_outlined,
      LaundryRole.factoryManager => Icons.factory_outlined,
      LaundryRole.customer => Icons.person_outline,
    };
