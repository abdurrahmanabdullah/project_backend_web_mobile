import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';

/// One row of an order, for example "3 white shirts".
class ClothLine {
  final String clothType;
  final int quantity;
  final String color;
  final String description1;
  final String description2;
  final String specialInstructions;
  final double unitPrice;
  final double damageCharge;

  const ClothLine({
    required this.clothType,
    required this.quantity,
    required this.color,
    required this.unitPrice,
    this.description1 = '',
    this.description2 = '',
    this.specialInstructions = '',
    this.damageCharge = LaundryRules.defaultDamageCharge,
  });

  double get total => quantity * unitPrice;
}

class StatusChange {
  final ClothStatus status;
  final DateTime at;
  final String by;
  final String note;

  const StatusChange({
    required this.status,
    required this.at,
    required this.by,
    this.note = '',
  });
}

/// One single piece of clothing with its own Tag ID and history.
class ClothItem {
  final String id;
  final String orderId;
  final int lineIndex;
  final String clothType;
  final String color;
  final String? tagId;

  /// Oldest first. Can only be added to, through [withStatus].
  final List<StatusChange> history;

  ClothItem({
    required this.id,
    required this.orderId,
    required this.lineIndex,
    required this.clothType,
    required this.color,
    required List<StatusChange> history,
    this.tagId,
  }) : history = List.unmodifiable(history);

  ClothStatus get status => history.last.status;

  String get name => '$color $clothType';

  ClothItem withStatus(StatusChange change) => _copy([...history, change]);

  ClothItem withTag(String tag) => _copy(history, tag: tag);

  ClothItem _copy(List<StatusChange> history, {String? tag}) => ClothItem(
        id: id,
        orderId: orderId,
        lineIndex: lineIndex,
        clothType: clothType,
        color: color,
        tagId: tag ?? tagId,
        history: history,
      );
}
