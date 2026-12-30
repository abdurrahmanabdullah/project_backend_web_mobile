import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';

class StockTransfer {
  final String id;
  final StockLocation from;
  final StockLocation to;

  /// Name of the shop or factory the clothes go to.
  final String location;
  final String responsible;
  final DateTime sentAt;
  final Set<String> itemIds;

  /// Null while the clothes are on the way.
  final DateTime? receivedAt;
  final Set<String> receivedIds;

  const StockTransfer({
    required this.id,
    required this.from,
    required this.to,
    required this.location,
    required this.responsible,
    required this.sentAt,
    required this.itemIds,
    this.receivedAt,
    this.receivedIds = const {},
  });

  bool get isReceived => receivedAt != null;

  int get sent => itemIds.length;

  int get received => receivedIds.length;

  /// MissingQuantity = SentQuantity - ReceivedQuantity, once it was counted.
  int get missing => isReceived ? sent - received : 0;

  bool get hasMismatch => missing > 0;

  Set<String> get missingIds =>
      isReceived ? itemIds.difference(receivedIds) : const {};

  StockTransfer receive(Set<String> ids, DateTime at) => StockTransfer(
        id: id,
        from: from,
        to: to,
        location: location,
        responsible: responsible,
        sentAt: sentAt,
        itemIds: itemIds,
        receivedAt: receivedAt ?? at,
        receivedIds: {...receivedIds, ...ids},
      );
}
