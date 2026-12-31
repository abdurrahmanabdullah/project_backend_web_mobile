import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/pages/customers_page.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// First step of an order: a short form for a new customer, with the saved
/// customers in a second tab. The open tab decides who the order is for.
class OrderCustomerStep extends StatefulWidget {
  /// Null while the form is not finished, or nobody is chosen in the list.
  final ValueChanged<LaundryCustomer?> onChanged;

  const OrderCustomerStep({super.key, required this.onChanged});

  @override
  State<OrderCustomerStep> createState() => OrderCustomerStepState();
}

class OrderCustomerStepState extends State<OrderCustomerStep>
    with SingleTickerProviderStateMixin {
  final _controller = Get.find<LaundryController>();
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _address = TextEditingController();
  final _floor = TextEditingController();
  late final _tabs = TabController(length: 2, vsync: this)
    ..addListener(_report);

  LaundryCustomer? _picked;

  bool get _isForm => _tabs.index == 0;

  @override
  void dispose() {
    _tabs.dispose();
    for (final field in [_name, _mobile, _address, _floor]) {
      field.dispose();
    }
    super.dispose();
  }

  /// Marks the boxes that still need something. False in the list tab.
  bool showProblems() => _isForm && !_formKey.currentState!.validate();

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? 'Fill this in' : null;

  void _report() {
    final isFilled = _required(_name.text) == null &&
        _required(_address.text) == null &&
        _controller.mobileProblem(_mobile.text) == null;
    widget.onChanged(!_isForm
        ? _picked
        : isFilled
            ? LaundryCustomer(
                id: '',
                name: _name.text.trim(),
                mobile: _mobile.text.trim(),
                address: _address.text.trim(),
                floor: _floor.text.trim(),
              )
            : null);
  }

  Widget _field(TextEditingController field, String label, IconData icon,
          {String? Function(String?)? validator,
          TextInputType? keyboard,
          TextCapitalization capitals = TextCapitalization.none}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(
          controller: field,
          validator: validator,
          keyboardType: keyboard,
          textCapitalization: capitals,
          textInputAction: TextInputAction.next,
          autovalidateMode: AutovalidateMode.onUnfocus,
          onChanged: (_) => _report(),
          decoration: InputDecoration(
              labelText: label, prefixIcon: Icon(icon, size: 20)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Column(
      children: [
        Material(
          color: colors.surface,
          child: TabBar(
            controller: _tabs,
            labelColor: colors.primary,
            unselectedLabelColor: colors.muted,
            indicatorColor: colors.primary,
            dividerColor: colors.border,
            tabs: const [
              Tab(text: 'New customer'),
              Tab(text: 'Customer list'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              _KeepAlive(
                child: Form(
                  key: _formKey,
                  child: LaundryList(children: [
                    _field(_name, 'Name', Icons.person_outline,
                        validator: _required,
                        capitals: TextCapitalization.words),
                    _field(_mobile, 'Mobile number', Icons.phone_outlined,
                        validator: (value) =>
                            _controller.mobileProblem(value ?? ''),
                        keyboard: TextInputType.phone),
                    _field(_address, 'Address', Icons.location_on_outlined,
                        validator: _required,
                        capitals: TextCapitalization.sentences),
                    _field(_floor, 'Floor number (optional)',
                        Icons.apartment_outlined),
                  ]),
                ),
              ),
              _KeepAlive(
                child: CustomersView(
                  selectedId: _picked?.id,
                  onSelected: (customer) {
                    setState(() => _picked = customer);
                    _report();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Keeps what was typed when the other tab is open.
class _KeepAlive extends StatefulWidget {
  final Widget child;

  const _KeepAlive({required this.child});

  @override
  State<_KeepAlive> createState() => _KeepAliveState();
}

class _KeepAliveState extends State<_KeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
