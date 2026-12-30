import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/domain/entities/order_charges.dart';

class LaundryOrder {
  final String id;
  final LaundryCustomer customer;
  final ServiceType serviceType;
  final String serviceLocation;
  final String salesman;
  final DateTime orderDate;
  final DateTime tentativeDate;
  final List<ClothLine> lines;
  final List<ClothItem> items;
  final double amountPaid;
  final bool servicePaid;

  /// The rules on the day of the order, so later changes keep old totals.
  final LaundryRules rules;

  const LaundryOrder({
    required this.id,
    required this.customer,
    required this.serviceType,
    required this.serviceLocation,
    required this.salesman,
    required this.orderDate,
    required this.tentativeDate,
    required this.lines,
    required this.items,
    this.amountPaid = 0,
    this.servicePaid = false,
    this.rules = const LaundryRules(),
  });

  OrderCharges get charges => OrderCharges.calculate(
        lines: lines,
        items: items,
        orderDate: orderDate,
        serviceType: serviceType,
        rules: rules,
        amountPaid: amountPaid,
        servicePaid: servicePaid,
      );

  int count(bool Function(ClothStatus status) test) =>
      items.where((item) => test(item.status)).length;

  int get total => items.length;

  int get completed => count((status) => status.isFinished);

  int get lostOrDamaged => count((status) => status.isIncident);

  int get incomplete => total - completed - lostOrDamaged;

  int get tagged => items.where((item) => item.tagId != null).length;

  bool get isLate =>
      status != OrderStatus.delivered &&
      DateTime.now().isAfter(tentativeDate.add(const Duration(days: 1)));

  OrderStatus get status {
    final active = [
      for (final item in items)
        if (!item.status.isIncident) item.status
    ];
    bool all(bool Function(ClothStatus) test) => active.every(test);
    bool any(bool Function(ClothStatus) test) => active.any(test);

    if (active.isEmpty) return OrderStatus.lostOrDamaged;
    if (all((s) => s == ClothStatus.delivered)) return OrderStatus.delivered;
    if (all((s) =>
        s == ClothStatus.readyForDelivery || s == ClothStatus.delivered)) {
      return OrderStatus.readyForDelivery;
    }
    if (all((s) => s.isFinished)) return OrderStatus.completed;
    if (any((s) => s.isFinished)) return OrderStatus.partialCompletion;
    if (any((s) => s.isAtFactory)) return OrderStatus.processing;
    if (any((s) => s == ClothStatus.sentToFactory)) {
      return OrderStatus.sentToFactory;
    }
    if (any(
        (s) => s == ClothStatus.receivedAtShop || s == ClothStatus.tagged)) {
      return OrderStatus.atShop;
    }
    if (any((s) => s == ClothStatus.collected)) return OrderStatus.collected;
    return OrderStatus.created;
  }

  LaundryOrder copyWith({
    LaundryCustomer? customer,
    DateTime? tentativeDate,
    List<ClothItem>? items,
    double? amountPaid,
    bool? servicePaid,
  }) =>
      LaundryOrder(
        id: id,
        customer: customer ?? this.customer,
        serviceType: serviceType,
        serviceLocation: serviceLocation,
        salesman: salesman,
        orderDate: orderDate,
        tentativeDate: tentativeDate ?? this.tentativeDate,
        lines: lines,
        items: items ?? this.items,
        amountPaid: amountPaid ?? this.amountPaid,
        servicePaid: servicePaid ?? this.servicePaid,
        rules: rules,
      );
}
