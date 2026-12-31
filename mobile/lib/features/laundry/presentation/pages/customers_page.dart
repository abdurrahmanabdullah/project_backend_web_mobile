import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/order_card.dart';

class CustomersView extends StatefulWidget {
  /// When set, tapping a customer selects them instead of opening them.
  final ValueChanged<LaundryCustomer>? onSelected;

  /// Marked in the list, together with [onSelected].
  final String? selectedId;

  const CustomersView({super.key, this.onSelected, this.selectedId});

  @override
  State<CustomersView> createState() => _CustomersViewState();
}

class _CustomersViewState extends State<CustomersView> {
  final _controller = Get.find<LaundryController>();
  var _search = '';

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Obx(() {
      final customers = _controller.customers
          .where((customer) => [customer.name, customer.mobile, customer.id]
              .any((text) => text.toLowerCase().contains(_search)))
          .toList();
      return LaundryList(children: [
        TextField(
          onChanged: (value) =>
              setState(() => _search = value.trim().toLowerCase()),
          decoration: InputDecoration(
            hintText: 'Name, mobile or customer ID',
            prefixIcon: Icon(Icons.search, color: colors.muted),
          ),
        ),
        const SizedBox(height: 12),
        if (widget.onSelected == null) ...[
          OutlinedButton.icon(
            onPressed: () => Get.toNamed('/laundry/customers/create'),
            icon: const Icon(Icons.person_add_alt),
            label: const Text('Add customer'),
          ),
          const SizedBox(height: 12),
        ],
        if (customers.isEmpty)
          const EmptyState(Icons.people_outline, 'No customers found',
              'Check the spelling, or add a new customer.'),
        for (final customer in customers)
          LaundryCard(
            borderColor:
                customer.id == widget.selectedId ? colors.primary : null,
            onTap: () => widget.onSelected != null
                ? widget.onSelected!(customer)
                : Get.toNamed('/laundry/customers/view/${customer.id}'),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.tint(colors.primary),
                  child: Text(customer.name.characters.first.toUpperCase(),
                      style: TextStyle(
                          color: colors.primary, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(customer.name,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                      Text('${customer.mobile}  ·  ${customer.id}',
                          style: TextStyle(color: colors.muted, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (customer.id == widget.selectedId)
                  Icon(Icons.check_circle,
                      color: colors.primary, semanticLabel: 'Chosen')
                else
                  Text(
                    switch (_controller.ordersOf(customer).length) {
                      1 => '1 order',
                      final count => '$count orders',
                    },
                    style: TextStyle(color: colors.muted, fontSize: 13),
                  ),
              ],
            ),
          ),
      ]);
    });
  }
}

class CustomersPage extends StatelessWidget {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Customers')),
        body: const CustomersView(),
      );
}

class CustomerDetailsPage extends StatelessWidget {
  final String id;

  const CustomerDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    return Obx(() {
      final customer = controller.customers.firstWhereOrNull((c) => c.id == id);
      final orders =
          customer == null ? const [] : controller.ordersOf(customer);
      return Scaffold(
        appBar: AppBar(
          title: Text(customer?.name ?? 'Customer'),
          actions: [
            if (customer != null)
              IconButton(
                tooltip: 'Edit',
                onPressed: () => Get.toNamed('/laundry/customers/edit/$id'),
                icon: const Icon(Icons.edit_outlined),
              ),
          ],
        ),
        body: customer == null
            ? const EmptyState(Icons.person_off_outlined, 'Customer not found',
                'They may have been removed.')
            : LaundryList(children: [
                LaundryCard(
                  child: Column(children: [
                    InfoRow('Customer ID', customer.id),
                    InfoRow('Mobile', customer.mobile),
                    InfoRow('Address', customer.address),
                    InfoRow(
                        'Floor', customer.floor.isEmpty ? '-' : customer.floor),
                    InfoRow(
                        'Additional address',
                        customer.additionalAddress.isEmpty
                            ? '-'
                            : customer.additionalAddress),
                  ]),
                ),
                SectionTitle('Orders (${orders.length})'),
                if (orders.isEmpty)
                  const EmptyState(Icons.receipt_long_outlined, 'No orders yet',
                      'New orders for this customer appear here.'),
                for (final order in orders) OrderCard(order),
              ]),
      );
    });
  }
}
