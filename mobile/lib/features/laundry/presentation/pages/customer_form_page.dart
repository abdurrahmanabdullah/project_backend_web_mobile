import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Adds a customer, or edits the one with [id]. Closes with the customer.
class CustomerFormPage extends StatefulWidget {
  final String? id;

  const CustomerFormPage({super.key, this.id});

  @override
  State<CustomerFormPage> createState() => _CustomerFormPageState();
}

class _CustomerFormPageState extends State<CustomerFormPage> {
  final _controller = Get.find<LaundryController>();
  final _formKey = GlobalKey<FormState>();
  late final _customer =
      _controller.customers.firstWhereOrNull((c) => c.id == widget.id);
  late final _name = TextEditingController(text: _customer?.name);
  late final _mobile = TextEditingController(text: _customer?.mobile);
  late final _address = TextEditingController(text: _customer?.address);
  late final _floor = TextEditingController(text: _customer?.floor);
  late final _additional =
      TextEditingController(text: _customer?.additionalAddress);

  @override
  void dispose() {
    for (final field in [_name, _mobile, _address, _floor, _additional]) {
      field.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final customer = LaundryCustomer(
      id: _customer?.id ?? _controller.nextCustomerId,
      name: _name.text.trim(),
      mobile: _mobile.text.trim(),
      address: _address.text.trim(),
      floor: _floor.text.trim(),
      additionalAddress: _additional.text.trim(),
    );
    _controller.saveCustomer(customer);
    Navigator.pop(context, customer);
  }

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? 'Fill this in' : null;

  String? _validMobile(String? value) {
    final mobile = (value ?? '').trim();
    if (!RegExp(r'^01\d{9}$').hasMatch(mobile)) {
      return 'Enter 11 digits, starting with 01';
    }
    final isUsed = _controller.customers.any((customer) =>
        customer.mobile == mobile && customer.id != _customer?.id);
    return isUsed ? 'Another customer has this number' : null;
  }

  Widget _field(TextEditingController field, String label,
          {String? Function(String?)? validator,
          TextInputType? keyboard,
          int maxLines = 1}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(
          controller: field,
          validator: validator,
          keyboardType: keyboard,
          maxLines: maxLines,
          textInputAction: maxLines == 1 ? TextInputAction.next : null,
          decoration: InputDecoration(labelText: label),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: Text(_customer == null ? 'Add customer' : 'Edit customer')),
        bottomNavigationBar: BottomActions(children: [
          ElevatedButton(onPressed: _save, child: const Text('Save customer')),
        ]),
        body: Form(
          key: _formKey,
          child: LaundryList(children: [
            InfoRow('Customer ID', _customer?.id ?? _controller.nextCustomerId),
            const SizedBox(height: 12),
            _field(_name, 'Name', validator: _required),
            _field(_mobile, 'Mobile number',
                validator: _validMobile, keyboard: TextInputType.phone),
            _field(_address, 'Address', validator: _required, maxLines: 2),
            _field(_floor, 'Floor number'),
            _field(_additional, 'Additional address information', maxLines: 2),
          ]),
        ),
      );
}
