import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_data.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_incident.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/domain/entities/stock_transfer.dart';

/// Sample data for the screens. Replace this class with a remote data source
/// when the backend has laundry endpoints.
class LaundryDummyDataSource {
  static const salesmen = ['Rahim Uddin', 'Karim Hossain'];
  static const shops = ['Uttara Shop', 'Banani Shop'];
  static const factories = ['Gazipur Factory', 'Tongi Factory'];

  static const _customers = [
    LaundryCustomer(
      id: 'CUS-101',
      name: 'Nusrat Jahan',
      mobile: '01700000101',
      address: 'House 12, Road 7, Sector 4, Uttara',
      floor: '5',
      additionalAddress: 'Beside the park gate',
    ),
    LaundryCustomer(
      id: 'CUS-102',
      name: 'Tanvir Ahmed',
      mobile: '01700000102',
      address: 'House 45, Road 11, Banani',
      floor: '3',
    ),
    LaundryCustomer(
      id: 'CUS-103',
      name: 'Hotel Sunrise',
      mobile: '01700000103',
      address: '22 Airport Road, Dhaka',
      floor: 'G',
      additionalAddress: 'Use the service entrance',
    ),
    LaundryCustomer(
      id: 'CUS-104',
      name: 'Farhana Islam',
      mobile: '01700000104',
      address: 'Flat B2, 18 Lake Road, Gulshan',
      floor: '2',
    ),
  ];

  final _now = DateTime.now();
  final _orders = <LaundryOrder>[];
  final _transfers = <StockTransfer>[];
  final _incidents = <LaundryIncident>[];
  var _tag = 2040;

  Future<LaundryData> index() async {
    if (_orders.isEmpty) _build();
    return LaundryData(
      customers: _customers,
      orders: _orders,
      transfers: _transfers,
      incidents: _incidents,
    );
  }

  void _build() {
    const created = ClothStatus.orderCreated;
    const done = ClothStatus.completed;
    const incomplete = ClothStatus.incomplete;

    _add(1001, 0, ServiceType.pickUp,
        daysAgo: 6,
        salesman: 0,
        paid: 330,
        servicePaid: true,
        clothes: [
          (_shirt('White', 3), List.filled(3, ClothStatus.delivered)),
          (_saree('Red'), [ClothStatus.delivered]),
        ]);
    _add(1002, 1, ServiceType.dropOff,
        daysAgo: 4,
        salesman: 0,
        paid: 200,
        clothes: [
          (_suit('Navy'), [ClothStatus.readyForDelivery]),
          (_shirt('Blue', 2), List.filled(2, ClothStatus.readyForDelivery)),
        ]);
    _add(1003, 2, ServiceType.pickUp,
        daysAgo: 3,
        salesman: 0,
        paid: 500,
        clothes: [
          (
            const ClothLine(
              clothType: 'Bed Sheet',
              quantity: 10,
              color: 'White',
              description1: 'King size',
              description2: 'Hotel logo on the corner',
              specialInstructions: 'Hot wash, no softener',
              unitPrice: 80,
            ),
            [done, done, ...List.filled(8, incomplete)]
          ),
        ]);
    _add(1004, 3, ServiceType.pickUp, daysAgo: 3, salesman: 1, clothes: [
      (_saree('Green'), [ClothStatus.damaged]),
      (
        _shirt('Black', 3),
        [ClothStatus.processing, ClothStatus.processing, ClothStatus.lost]
      ),
    ]);
    _add(1005, 0, ServiceType.dropOff, daysAgo: 2, salesman: 0, clothes: [
      (
        _shirt('Sky Blue', 4),
        [
          ...List.filled(3, ClothStatus.factoryReceived),
          ClothStatus.sentToFactory
        ]
      ),
    ]);
    _add(1006, 1, ServiceType.pickUp, daysAgo: 1, salesman: 1, clothes: [
      (_suit('Grey'), [ClothStatus.sentToFactory]),
      (_shirt('White', 2), List.filled(2, ClothStatus.sentToFactory)),
    ]);
    _add(1007, 3, ServiceType.dropOff, daysAgo: 1, salesman: 0, clothes: [
      (_shirt('Pink', 2), List.filled(2, ClothStatus.tagged)),
      (_saree('Yellow'), [ClothStatus.tagged]),
    ]);
    _add(1008, 2, ServiceType.pickUp, daysAgo: 1, salesman: 0, clothes: [
      (
        const ClothLine(
          clothType: 'Curtain',
          quantity: 4,
          color: 'Beige',
          description1: 'Lobby curtains',
          unitPrice: 120,
        ),
        List.filled(4, ClothStatus.receivedAtShop)
      ),
    ]);
    _add(1009, 1, ServiceType.pickUp, daysAgo: 0, salesman: 0, clothes: [
      (_shirt('White', 5), List.filled(5, ClothStatus.collected)),
    ]);
    _add(1010, 0, ServiceType.dropOff, daysAgo: 0, salesman: 0, clothes: [
      (_suit('Black'), [created]),
      (_shirt('Cream', 2), List.filled(2, created)),
    ]);
    // Newest first, like the lists show them
    _orders.setAll(0, _orders.reversed.toList());
    _transfers.sort((a, b) => b.sentAt.compareTo(a.sentAt));
  }

  static ClothLine _shirt(String color, int quantity) => ClothLine(
        clothType: 'Shirt',
        quantity: quantity,
        color: color,
        description1: 'Cotton',
        unitPrice: 50,
      );

  static ClothLine _saree(String color) => ClothLine(
        clothType: 'Saree',
        quantity: 1,
        color: color,
        description1: 'Silk',
        specialInstructions: 'Dry clean only',
        unitPrice: 180,
      );

  static ClothLine _suit(String color) => ClothLine(
        clothType: 'Suit',
        quantity: 1,
        color: color,
        description1: 'Two pieces',
        unitPrice: 300,
      );

  void _add(
    int number,
    int customer,
    ServiceType service, {
    required int daysAgo,
    required int salesman,
    required List<(ClothLine, List<ClothStatus>)> clothes,
    double paid = 0,
    bool servicePaid = false,
  }) {
    final id = 'ORD-$number';
    final shop = shops[salesman];
    final factory = factories[salesman];
    final orderDate = daysAgo == 0
        ? _now.subtract(const Duration(minutes: 40))
        : DateTime(_now.year, _now.month, _now.day - daysAgo,
            number.isEven ? 10 : 15, 20);
    final items = <ClothItem>[];
    for (final (index, (line, statuses)) in clothes.indexed) {
      for (final status in statuses) {
        items.add(_item(id, items.length + 1, index, line, status, orderDate,
            salesmen[salesman]));
      }
    }

    _orders.add(LaundryOrder(
      id: id,
      customer: _customers[customer],
      serviceType: service,
      serviceLocation:
          service == ServiceType.pickUp ? _customers[customer].address : shop,
      salesman: salesmen[salesman],
      orderDate: orderDate,
      tentativeDate: const LaundryRules().tentativeDeliveryDate(orderDate),
      lines: [for (final (line, _) in clothes) line],
      items: items,
      amountPaid: paid,
      servicePaid: servicePaid,
    ));
    _addTransfer(items, StockLocation.salesman, StockLocation.shop, shop,
        salesmen[salesman], ClothStatus.receivedAtShop);
    _addTransfer(items, StockLocation.shop, StockLocation.factory, factory,
        'Jamal Mia', ClothStatus.factoryReceived);
    _addTransfer(items, StockLocation.factory, StockLocation.shop, shop,
        'Selim Reza', ClothStatus.readyForDelivery);
  }

  ClothItem _item(String orderId, int number, int lineIndex, ClothLine line,
      ClothStatus status, DateTime orderDate, String salesman) {
    final path = [
      ...ClothStatus.values.takeWhile((s) =>
          s != ClothStatus.incomplete &&
          s != status &&
          (!status.isIncident || s != ClothStatus.completed)),
      if (status.index > ClothStatus.incomplete.index && !status.isIncident)
        ...ClothStatus.values
            .sublist(ClothStatus.completed.index, status.index),
      status,
    ];
    final gap = _now.difference(orderDate) ~/ (path.length + 1);
    final step =
        gap > const Duration(hours: 5) ? const Duration(hours: 5) : gap;
    final isTagged = path.contains(ClothStatus.tagged);
    final item = ClothItem(
      id: '$orderId-$number',
      orderId: orderId,
      lineIndex: lineIndex,
      clothType: line.clothType,
      color: line.color,
      tagId: isTagged ? 'TAG-${++_tag}' : null,
      history: [
        for (final (index, status_) in path.indexed)
          StatusChange(
            status: status_,
            at: orderDate.add(step * index),
            by: switch (status_) {
              ClothStatus.orderCreated ||
              ClothStatus.collected ||
              ClothStatus.delivered =>
                salesman,
              ClothStatus.receivedAtShop ||
              ClothStatus.tagged ||
              ClothStatus.sentToFactory ||
              ClothStatus.readyForDelivery =>
                'Jamal Mia',
              _ => 'Selim Reza',
            },
          ),
      ],
    );
    if (status.isIncident) {
      _incidents.add(LaundryIncident(
        orderId: orderId,
        itemId: item.id,
        tagId: item.tagId,
        clothType: item.clothType,
        color: item.color,
        type: status,
        reason: status == ClothStatus.lost
            ? 'Not found after washing'
            : 'Colour faded during dry cleaning',
        department: 'Factory',
        at: item.history.last.at,
        reportedBy: item.history.last.by,
      ));
    }
    return item;
  }

  /// Adds the transfer that must have happened for clothes that already
  /// reached [arrived], or that are on the way to the factory.
  void _addTransfer(List<ClothItem> items, StockLocation from, StockLocation to,
      String location, String by, ClothStatus arrived) {
    StatusChange? change(ClothItem item, ClothStatus status) =>
        item.history.where((entry) => entry.status == status).firstOrNull;

    final received = items.where((item) => change(item, arrived) != null);
    final onTheWay = to == StockLocation.factory
        ? items.where((item) => item.status == ClothStatus.sentToFactory)
        : const <ClothItem>[];
    if (received.isEmpty && onTheWay.isEmpty) return;

    final receivedAt =
        received.isEmpty ? null : change(received.first, arrived)!.at;
    _transfers.add(StockTransfer(
      id: 'TRF-${501 + _transfers.length}',
      from: from,
      to: to,
      location: location,
      responsible: by,
      sentAt: receivedAt?.subtract(const Duration(minutes: 90)) ??
          onTheWay.first.history.last.at,
      itemIds: {...received.map((i) => i.id), ...onTheWay.map((i) => i.id)},
      receivedAt: receivedAt,
      receivedIds: {...received.map((i) => i.id)},
    ));
  }
}
