import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/domain/entities/order_charges.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/charge_breakdown.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/cloth_line_sheet.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_confirmation.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_customer_step.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_review_section.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_step_header.dart';

class CreateOrderPage extends StatefulWidget {
  const CreateOrderPage({super.key});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  static const _steps = ['Customer', 'Clothes', 'Service', 'Review'];
  static const _icons = [
    Icons.person,
    Icons.checkroom,
    Icons.two_wheeler,
    Icons.receipt_long,
  ];

  final _controller = Get.find<LaundryController>();
  final _customerStep = GlobalKey<OrderCustomerStepState>();
  final _place = TextEditingController();
  final _advance = TextEditingController(text: '0');
  final _lines = <ClothLine>[];

  var _step = 0;
  var _orderDate = DateTime.now();
  LaundryCustomer? _customer;
  ServiceType? _service;
  DateTime? _customDate;
  var _servicePaid = false;

  /// Until the place is typed by hand, it follows the customer's address.
  var _placeTyped = false;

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
        _servicePaid = false;
        _placeTyped = false;
        _fillPlace();
      });

  void _fillPlace() {
    if (_placeTyped || _service == null) return;
    _place.text = _service == ServiceType.pickUp
        ? _customer?.fullAddress ?? ''
        : LaundryDummyDataSource.shops.first;
  }

  /// Why a step is not finished, or null when it is.
  String? _problemOf(int step) => switch (step) {
        0 => _customer == null ? 'Add or choose a customer' : null,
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

  /// Steps can be opened in any order. Only creating needs all of them.
  void _open(int step) {
    FocusScope.of(context).unfocus();
    setState(() {
      _step = step;
      _fillPlace();
    });
  }

  void _next() {
    final problem = _problemOf(_step);
    if (problem != null) {
      final isShown =
          _step == 0 && (_customerStep.currentState?.showProblems() ?? false);
      if (!isShown) showMessage(context, problem);
      return;
    }
    _open(_step + 1);
  }

  void _create() {
    for (var step = 0; step < _steps.length; step++) {
      final problem = _problemOf(step);
      if (problem != null) {
        showMessage(context, problem);
        return;
      }
    }
    var customer = _customer!;
    if (customer.id.isEmpty) {
      customer = LaundryCustomer(
        id: _controller.nextCustomerId,
        name: customer.name,
        mobile: customer.mobile,
        address: customer.address,
        floor: customer.floor,
      );
      _controller.saveCustomer(customer);
    }
    final order = _controller.createOrder(
      customer: customer,
      serviceType: _service!,
      serviceLocation: _place.text.trim(),
      orderDate: _orderDate,
      tentativeDate: _deliveryDate,
      lines: List.of(_lines),
      amountPaid: _advanceAmount,
      servicePaid: _servicePaid,
    );
    showMessage(context, '${order.id} created');
    sendOrderConfirmation(context, order);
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
  Widget build(BuildContext context) {
    final isLast = _step == _steps.length - 1;
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _open(_step - 1);
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('New order')),
        bottomNavigationBar: BottomActions(children: [
          if (_step > 0)
            OutlinedButton.icon(
              onPressed: () => _open(_step - 1),
              icon: const Icon(Icons.arrow_back, size: 18),
              label: const Text('Previous'),
            ),
          ElevatedButton(
            onPressed: isLast ? _create : _next,
            child: Text(isLast ? 'Create order' : 'Next: ${_steps[_step + 1]}'),
          ),
        ]),
        body: Column(
          children: [
            OrderStepHeader(
              current: _step,
              onSelected: _open,
              steps: [
                for (final (index, title) in _steps.indexed)
                  OrderStep(title, _icons[index],
                      isDone: index < _steps.length - 1 &&
                          _problemOf(index) == null),
              ],
            ),
            Expanded(
              // Keeps every step alive, so nothing typed is lost
              child: IndexedStack(
                index: _step,
                sizing: StackFit.expand,
                children: [
                  OrderCustomerStep(
                    key: _customerStep,
                    onChanged: (customer) =>
                        setState(() => _customer = customer),
                  ),
                  _clothesStep(context),
                  _serviceStep(context),
                  _reviewStep(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
          onChanged: (_) => setState(() => _placeTyped = true),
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

  Widget _reviewStep(BuildContext context) {
    final customer = _customer;
    final service = _service;
    final quantity = _lines.fold(0, (sum, line) => sum + line.quantity);
    final problems = [for (var step = 0; step < 3; step++) _problemOf(step)];
    final missing = problems.nonNulls.toList();

    return LaundryList(children: [
      if (missing.isNotEmpty) _warning(context, missing),
      OrderReviewSection(
        icon: _icons[0],
        title: 'Customer',
        summary: problems[0] ?? customer!.name,
        isDone: problems[0] == null,
        onEdit: () => _open(0),
        children: [
          if (customer != null) ...[
            InfoRow('Name', customer.name),
            InfoRow('Mobile', customer.mobile),
            InfoRow('Address', customer.fullAddress),
          ],
        ],
      ),
      OrderReviewSection(
        icon: _icons[1],
        title: 'Clothes',
        summary:
            problems[1] ?? '${clothes(quantity)} · ${money(_charges.laundry)}',
        isDone: problems[1] == null,
        onEdit: () => _open(1),
        children: [
          for (final line in _lines)
            InfoRow('${line.quantity} × ${line.color} ${line.clothType}',
                money(line.total)),
        ],
      ),
      OrderReviewSection(
        icon: _icons[2],
        title: 'Service',
        summary: problems[2] ??
            '${service!.label} · delivery ${shortDate(_deliveryDate)}',
        isDone: problems[2] == null,
        onEdit: () => _open(2),
        children: [
          if (service != null) InfoRow('Service', service.label),
          if (_place.text.isNotEmpty) InfoRow('Place', _place.text),
          InfoRow('Order date', dateTime(_orderDate)),
          InfoRow('Tentative delivery', shortDate(_deliveryDate)),
        ],
      ),
      OrderReviewSection(
        icon: Icons.payments,
        title: 'Payment',
        summary: _problemOf(3) ??
            (missing.isEmpty
                ? 'Total ${money(_charges.total)}'
                : 'Finish the other steps first'),
        isDone: _problemOf(3) == null,
        isOpen: true,
        children: [
          TextField(
            controller: _advance,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
                labelText: 'Advance for laundry charges', suffixText: 'TK'),
          ),
          if (service != null &&
              _rules.collectServiceChargeAtOrder &&
              _charges.service > 0)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _servicePaid,
              onChanged: (value) => setState(() => _servicePaid = value!),
              title: Text('${service.label} charge is paid too'),
            ),
          const SizedBox(height: 12),
          if (service != null) ChargeBreakdown(_charges, service),
        ],
      ),
    ]);
  }

  Widget _warning(BuildContext context, List<String> missing) {
    final colors = LaundryColors.of(context);
    return LaundryCard(
      color: Color.alphaBlend(colors.tint(colors.red), colors.surface),
      borderColor: colors.red,
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: colors.red),
          const SizedBox(width: 12),
          Expanded(
            child: Text('Not finished yet: ${missing.join(', ')}',
                style: TextStyle(color: colors.red, height: 1.4)),
          ),
        ],
      ),
    );
  }
}
