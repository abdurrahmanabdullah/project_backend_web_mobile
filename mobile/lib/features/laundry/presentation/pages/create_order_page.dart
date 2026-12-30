import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/domain/entities/order_charges.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/pages/customers_page.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/charge_breakdown.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/cloth_line_sheet.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

class CreateOrderPage extends StatefulWidget {
  const CreateOrderPage({super.key});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  static const _steps = ['Customer', 'Clothes', 'Service', 'Review'];

  final _controller = Get.find<LaundryController>();
  final _place = TextEditingController();
  final _advance = TextEditingController(text: '0');
  final _lines = <ClothLine>[];

  var _step = 0;
  var _orderDate = DateTime.now();
  LaundryCustomer? _customer;
  ServiceType? _service;
  DateTime? _customDate;
  var _servicePaid = false;

  LaundryRules get _rules => _controller.rules.value;

  DateTime get _deliveryDate =>
      _customDate ?? _rules.tentativeDeliveryDate(_orderDate);

  double get _advanceAmount => double.tryParse(_advance.text) ?? 0;

  OrderCharges get _charges => OrderCharges.calculate(
        lines: _lines,
        orderDate: _orderDate,
        serviceType: _service ?? ServiceType.pickUp,
        rules: _rules,
        amountPaid: _advanceAmount,
        servicePaid: _servicePaid,
      );

  @override
  void dispose() {
    _place.dispose();
    _advance.dispose();
    super.dispose();
  }

  void _selectService(ServiceType service) => setState(() {
        _service = service;
        _place.text = service == ServiceType.pickUp
            ? _customer!.fullAddress
            : LaundryDummyDataSource.shops.first;
        _servicePaid = false;
      });

  /// Why the current step is not finished, or null when it is.
  String? get _problem => switch (_step) {
        0 => _customer == null ? 'Choose a customer first' : null,
        1 => _lines.isEmpty ? 'Add at least one cloth' : null,
        2 => _service == null
            ? 'Choose Pick-up or Drop-off'
            : _place.text.trim().isEmpty
                ? 'Enter the place'
                : null,
        _ => _advanceAmount < 0 || _charges.otherUnpaid < 0
            ? 'The advance is more than the charges'
            : null,
      };

  void _next() {
    final problem = _problem;
    if (problem != null) {
      showMessage(context, problem);
      return;
    }
    FocusScope.of(context).unfocus();
    if (_step < _steps.length - 1) {
      setState(() => _step++);
      return;
    }
    final order = _controller.createOrder(
      customer: _customer!,
      serviceType: _service!,
      serviceLocation: _place.text.trim(),
      orderDate: _orderDate,
      tentativeDate: _deliveryDate,
      lines: List.of(_lines),
      amountPaid: _advanceAmount,
      servicePaid: _servicePaid,
    );
    showMessage(context, '${order.id} created');
    Get.offNamed('/laundry/receipt/${order.id}');
  }

  Future<void> _editLine([int? index]) async {
    final line = await showClothLineSheet(context,
        line: index == null ? null : _lines[index]);
    if (line == null) return;
    setState(() => index == null ? _lines.add(line) : _lines[index] = line);
  }

  Future<void> _pickDate({required bool isDelivery}) async {
    final date = await showDatePicker(
      context: context,
      initialDate: isDelivery ? _deliveryDate : _orderDate,
      firstDate: isDelivery
          ? DateUtils.dateOnly(_orderDate)
          : DateTime.now().subtract(const Duration(days: 30)),
      lastDate: isDelivery
          ? DateTime.now().add(const Duration(days: 365))
          : DateTime.now(),
    );
    if (date == null) return;
    setState(() {
      if (isDelivery) {
        _customDate = date;
      } else {
        _orderDate = DateTime(date.year, date.month, date.day, _orderDate.hour,
            _orderDate.minute);
        if (_customDate?.isBefore(date) ?? false) _customDate = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: _step == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) setState(() => _step--);
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('New order')),
          bottomNavigationBar: BottomActions(children: [
            if (_step > 0)
              OutlinedButton(
                  onPressed: () => setState(() => _step--),
                  child: const Text('Back')),
            ElevatedButton(
              onPressed: _next,
              child: Text(_step < _steps.length - 1
                  ? 'Next: ${_steps[_step + 1]}'
                  : 'Create order'),
            ),
          ]),
          body: Column(
            children: [
              _StepHeader(_steps, _step),
              Expanded(
                child: KeyedSubtree(
                  key: ValueKey(_step),
                  child: switch (_step) {
                    0 => _customerStep(context),
                    1 => _clothesStep(context),
                    2 => _serviceStep(context),
                    _ => _reviewStep(context),
                  },
                ),
              ),
            ],
          ),
        ),
      );

  Widget _customerStep(BuildContext context) {
    final customer = _customer;
    if (customer == null) {
      return CustomersView(
          onSelected: (value) => setState(() => _customer = value));
    }
    return LaundryList(children: [
      LaundryCard(
        borderColor: LaundryColors.of(context).primary,
        child: Column(children: [
          InfoRow('Name', customer.name, isBold: true),
          InfoRow('Customer ID', customer.id),
          InfoRow('Mobile', customer.mobile),
          InfoRow('Address', customer.fullAddress),
          InfoRow('Earlier orders', '${_controller.ordersOf(customer).length}'),
        ]),
      ),
      OutlinedButton(
        onPressed: () => setState(() {
          _customer = null;
          _service = null;
        }),
        child: const Text('Choose another customer'),
      ),
    ]);
  }

  Widget _clothesStep(BuildContext context) {
    final colors = LaundryColors.of(context);
    final quantity = _lines.fold(0, (sum, line) => sum + line.quantity);
    return LaundryList(children: [
      if (_lines.isEmpty)
        const EmptyState(Icons.checkroom_outlined, 'No clothes yet',
            'Add each type and color as its own row.'),
      for (final (index, line) in _lines.indexed)
        LaundryCard(
          onTap: () => _editLine(index),
          padding: const EdgeInsets.fromLTRB(16, 12, 6, 12),
          child: Row(
            children: [
              Icon(clothIcon(line.clothType), color: colors.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${line.quantity} × ${line.color} ${line.clothType}',
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text('${money(line.unitPrice)} each',
                        style: TextStyle(color: colors.muted, fontSize: 13)),
                    if (line.specialInstructions.isNotEmpty)
                      Text(line.specialInstructions,
                          style: TextStyle(color: colors.amber, fontSize: 13)),
                  ],
                ),
              ),
              Text(money(line.total),
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              IconButton(
                tooltip: 'Remove',
                onPressed: () => setState(() => _lines.removeAt(index)),
                icon: Icon(Icons.close, color: colors.muted, size: 20),
              ),
            ],
          ),
        ),
      OutlinedButton.icon(
        onPressed: _editLine,
        icon: const Icon(Icons.add),
        label: const Text('Add clothes'),
      ),
      if (_lines.isNotEmpty) ...[
        const SizedBox(height: 16),
        InfoRow('${clothes(quantity)}, laundry total', money(_charges.laundry),
            isBold: true),
      ],
    ]);
  }

  Widget _serviceStep(BuildContext context) {
    final colors = LaundryColors.of(context);
    final isAfternoon = _orderDate.isAfter(
        DateTime(_orderDate.year, _orderDate.month, _orderDate.day, 12));
    return LaundryList(children: [
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, service)
                in _controller.allowedServices.indexed) ...[
              if (index > 0) const SizedBox(width: 12),
              Expanded(
                child: LaundryCard(
                  onTap: () => _selectService(service),
                  color: service == _service
                      ? Color.alphaBlend(
                          colors.tint(colors.primary), colors.surface)
                      : null,
                  borderColor: service == _service ? colors.primary : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                          service == ServiceType.pickUp
                              ? Icons.two_wheeler
                              : Icons.storefront_outlined,
                          color: colors.primary),
                      const SizedBox(height: 10),
                      Text(service.label,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(
                          service == ServiceType.pickUp
                              ? 'We collect from the customer'
                              : 'Customer brings it to the shop',
                          style: TextStyle(color: colors.muted, fontSize: 13)),
                      const SizedBox(height: 8),
                      Text('+ ${money(_rules.serviceChargeFor(service))}',
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      if (_service != null) ...[
        const SizedBox(height: 4),
        TextField(
          controller: _place,
          maxLines: 2,
          minLines: 1,
          decoration: InputDecoration(
              labelText: _service == ServiceType.pickUp
                  ? 'Pick-up place'
                  : 'Drop-off place'),
        ),
        const SizedBox(height: 12),
      ],
      const SectionTitle('Dates'),
      LaundryCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _dateRow('Order date', dateTime(_orderDate),
                () => _pickDate(isDelivery: false)),
            const Divider(),
            _dateRow('Tentative delivery', shortDate(_deliveryDate),
                () => _pickDate(isDelivery: true)),
            const SizedBox(height: 6),
            Text(
              _customDate != null
                  ? 'Changed by hand'
                  : isAfternoon
                      ? 'Ordered after 12:00 PM: '
                          '${LaundryRules.lateOrderDays} days'
                      : 'Ordered before 12:00 PM: '
                          '${_rules.normalOrderDays} days',
              style: TextStyle(color: colors.muted, fontSize: 13),
            ),
            if (_customDate != null)
              TextButton(
                onPressed: () => setState(() => _customDate = null),
                child: const Text('Use the calculated date'),
              ),
          ],
        ),
      ),
      InfoRow('Responsible', _controller.staffName),
    ]);
  }

  Widget _dateRow(String label, String value, VoidCallback onTap) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: TextStyle(
                            color: LaundryColors.of(context).muted,
                            fontSize: 13)),
                    Text(value,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              Icon(Icons.edit_calendar_outlined,
                  color: LaundryColors.of(context).primary),
            ],
          ),
        ),
      );

  Widget _reviewStep(BuildContext context) => LaundryList(children: [
        LaundryCard(
          child: Column(children: [
            InfoRow('Customer', _customer!.name),
            InfoRow('Service', _service!.label),
            InfoRow('Place', _place.text),
            InfoRow('Tentative delivery', shortDate(_deliveryDate)),
            const Divider(),
            for (final line in _lines)
              InfoRow('${line.quantity} × ${line.color} ${line.clothType}',
                  money(line.total)),
          ]),
        ),
        const SectionTitle('Payment now'),
        TextField(
          controller: _advance,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
              labelText: 'Advance for laundry charges', suffixText: 'TK'),
        ),
        if (_rules.collectServiceChargeAtOrder && _charges.service > 0)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _servicePaid,
            onChanged: (value) => setState(() => _servicePaid = value!),
            title: Text('${_service!.label} charge is paid too'),
          ),
        const SizedBox(height: 12),
        const SectionTitle('Charges'),
        LaundryCard(child: ChargeBreakdown(_charges, _service!)),
      ]);
}

class _StepHeader extends StatelessWidget {
  final List<String> steps;
  final int current;

  const _StepHeader(this.steps, this.current);

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Container(
      color: colors.surface,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          for (final (index, step) in steps.indexed) ...[
            if (index > 0) const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: index <= current ? colors.primary : colors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(step,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: index == current ? colors.text : colors.muted,
                        fontSize: 12,
                        fontWeight: index == current
                            ? FontWeight.w800
                            : FontWeight.w500,
                      )),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
