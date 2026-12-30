import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';

/// Full charge breakdown. Every extra charge is its own line, so the laundry
/// amount (quantity x unit price) is never changed by the extra rules.
class OrderCharges {
  final double laundry;
  final double damage;
  final double friday;
  final double service;

  /// Paid towards everything except the Pick-up/Drop-off charge.
  final double amountPaid;
  final bool servicePaid;

  const OrderCharges({
    required this.laundry,
    required this.damage,
    required this.friday,
    required this.service,
    this.amountPaid = 0,
    this.servicePaid = false,
  });

  factory OrderCharges.calculate({
    required List<ClothLine> lines,
    required DateTime orderDate,
    required ServiceType serviceType,
    required LaundryRules rules,
    List<ClothItem> items = const [],
    double amountPaid = 0,
    bool servicePaid = false,
  }) {
    final quantity = lines.fold(0, (sum, line) => sum + line.quantity);
    final isFriday = orderDate.weekday == DateTime.friday;

    return OrderCharges(
      laundry: lines.fold(0.0, (sum, line) => sum + line.total),
      damage: switch (rules.damageScope) {
        DamageChargeScope.incidentOnly => items
            .where((item) => item.status == ClothStatus.damaged)
            .fold(0.0, (sum, item) => sum + lines[item.lineIndex].damageCharge),
        DamageChargeScope.perOrder =>
          lines.isEmpty ? 0.0 : LaundryRules.defaultDamageCharge,
        DamageChargeScope.perCloth => lines.fold(
            0.0, (sum, line) => sum + line.quantity * line.damageCharge),
      },
      friday: !isFriday || lines.isEmpty
          ? 0
          : LaundryRules.fridayCharge *
              (rules.fridayScope == FridayChargeScope.perCloth ? quantity : 1),
      service: rules.serviceChargeFor(serviceType),
      amountPaid: amountPaid,
      servicePaid: servicePaid,
    );
  }

  double get total => laundry + damage + friday + service;

  double get paid => amountPaid + (servicePaid ? service : 0);

  double get unpaid => total - paid;

  /// Still to pay, without the Pick-up/Drop-off charge.
  double get otherUnpaid => laundry + damage + friday - amountPaid;

  PaymentStatus get status => unpaid <= 0
      ? PaymentStatus.paid
      : paid > 0
          ? PaymentStatus.partiallyPaid
          : PaymentStatus.unpaid;
}
