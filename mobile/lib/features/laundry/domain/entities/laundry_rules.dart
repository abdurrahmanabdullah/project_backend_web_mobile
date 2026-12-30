import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';

enum DamageChargeScope {
  incidentOnly('Damaged clothes only'),
  perOrder('Once per order'),
  perCloth('Every cloth');

  final String label;

  const DamageChargeScope(this.label);
}

enum FridayChargeScope {
  perOrder('Once per order'),
  perCloth('Every cloth');

  final String label;

  const FridayChargeScope(this.label);
}

enum SalesmanServices {
  both('Both'),
  pickUpOnly('Pick-up only'),
  dropOffOnly('Drop-off only');

  final String label;

  const SalesmanServices(this.label);
}

/// Business rules. The amounts are fixed by the specification; the choices are
/// the questions the client has not answered yet, so they can be switched.
class LaundryRules {
  static const double defaultDamageCharge = 200;
  static const double fridayCharge = 20;
  static const double serviceCharge = 70;
  static const int lateOrderDays = 4;

  /// The specification only says "normal schedule" for orders before noon.
  final int normalOrderDays;
  final DamageChargeScope damageScope;
  final FridayChargeScope fridayScope;
  final bool chargePickUp;
  final bool chargeDropOff;
  final bool collectServiceChargeAtOrder;
  final bool countFridays;
  final bool deliverInParts;
  final bool multipleLocations;
  final bool factoryCanReportIncidents;
  final SalesmanServices salesmanServices;

  const LaundryRules({
    this.normalOrderDays = 3,
    this.damageScope = DamageChargeScope.incidentOnly,
    this.fridayScope = FridayChargeScope.perOrder,
    this.chargePickUp = true,
    this.chargeDropOff = true,
    this.collectServiceChargeAtOrder = false,
    this.countFridays = true,
    this.deliverInParts = true,
    this.multipleLocations = true,
    this.factoryCanReportIncidents = true,
    this.salesmanServices = SalesmanServices.both,
  });

  double serviceChargeFor(ServiceType type) =>
      (type == ServiceType.pickUp ? chargePickUp : chargeDropOff)
          ? serviceCharge
          : 0;

  /// After 12:00 PM: +4 days. Before: the normal schedule.
  DateTime tentativeDeliveryDate(DateTime orderedAt) {
    final noon = DateTime(orderedAt.year, orderedAt.month, orderedAt.day, 12);
    var left = orderedAt.isAfter(noon) ? lateOrderDays : normalOrderDays;
    var date = DateTime(orderedAt.year, orderedAt.month, orderedAt.day);
    while (left > 0) {
      date = DateTime(date.year, date.month, date.day + 1);
      if (countFridays || date.weekday != DateTime.friday) left--;
    }
    return date;
  }

  LaundryRules copyWith({
    int? normalOrderDays,
    DamageChargeScope? damageScope,
    FridayChargeScope? fridayScope,
    bool? chargePickUp,
    bool? chargeDropOff,
    bool? collectServiceChargeAtOrder,
    bool? countFridays,
    bool? deliverInParts,
    bool? multipleLocations,
    bool? factoryCanReportIncidents,
    SalesmanServices? salesmanServices,
  }) =>
      LaundryRules(
        normalOrderDays: normalOrderDays ?? this.normalOrderDays,
        damageScope: damageScope ?? this.damageScope,
        fridayScope: fridayScope ?? this.fridayScope,
        chargePickUp: chargePickUp ?? this.chargePickUp,
        chargeDropOff: chargeDropOff ?? this.chargeDropOff,
        collectServiceChargeAtOrder:
            collectServiceChargeAtOrder ?? this.collectServiceChargeAtOrder,
        countFridays: countFridays ?? this.countFridays,
        deliverInParts: deliverInParts ?? this.deliverInParts,
        multipleLocations: multipleLocations ?? this.multipleLocations,
        factoryCanReportIncidents:
            factoryCanReportIncidents ?? this.factoryCanReportIncidents,
        salesmanServices: salesmanServices ?? this.salesmanServices,
      );
}
