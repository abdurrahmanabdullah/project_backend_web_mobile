import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';

/// A lost or damaged cloth.
class LaundryIncident {
  final String orderId;
  final String itemId;
  final String? tagId;
  final String clothType;
  final String color;

  /// [ClothStatus.lost] or [ClothStatus.damaged].
  final ClothStatus type;
  final String reason;
  final String department;
  final DateTime at;
  final String reportedBy;

  const LaundryIncident({
    required this.orderId,
    required this.itemId,
    required this.tagId,
    required this.clothType,
    required this.color,
    required this.type,
    required this.reason,
    required this.department,
    required this.at,
    required this.reportedBy,
  });
}
