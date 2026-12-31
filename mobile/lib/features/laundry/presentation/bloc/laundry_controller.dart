import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/laundry/domain/entities/cloth.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_incident.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/domain/entities/stock_transfer.dart';
import 'package:flutterbase/features/laundry/domain/usecases/get_laundry_data_usecase.dart';

/// Holds the laundry data while the app is open. Nothing is sent to the
/// backend yet, so every change is gone after a restart.
class LaundryController extends GetxController {
  final GetLaundryDataUseCase _getLaundryDataUseCase;

  LaundryController(this._getLaundryDataUseCase);

  final isLoading = true.obs;
  final role = LaundryRole.salesman.obs;
  final tabIndex = 0.obs;
  final rules = const LaundryRules().obs;
  final customers = <LaundryCustomer>[].obs;
  final orders = <LaundryOrder>[].obs;
  final transfers = <StockTransfer>[].obs;
  final incidents = <LaundryIncident>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    final data = (await _getLaundryDataUseCase()).getOrThrow();
    customers.assignAll(data.customers);
    orders.assignAll(data.orders);
    transfers.assignAll(data.transfers);
    incidents.assignAll(data.incidents);
    isLoading.value = false;
  }

  void changeRole(LaundryRole value) {
    role.value = value;
    tabIndex.value = 0;
  }

  // ---- Who is working, and what they may do ----

  String get staffName => switch (role.value) {
        LaundryRole.admin => 'Admin',
        LaundryRole.salesman => 'Rahim Uddin',
        LaundryRole.shopManager => 'Jamal Mia',
        LaundryRole.factoryManager => 'Selim Reza',
        LaundryRole.customer => 'Customer',
      };

  bool get isAdmin => role.value == LaundryRole.admin;

  bool get canSell => isAdmin || role.value == LaundryRole.salesman;

  bool get canManageShop => isAdmin || role.value == LaundryRole.shopManager;

  bool get canManageFactory =>
      isAdmin || role.value == LaundryRole.factoryManager;

  bool get canReportIncident =>
      canManageShop ||
      (role.value == LaundryRole.factoryManager &&
          rules.value.factoryCanReportIncidents);

  List<ServiceType> get allowedServices => isAdmin
      ? ServiceType.values
      : switch (rules.value.salesmanServices) {
          SalesmanServices.both => ServiceType.values,
          SalesmanServices.pickUpOnly => [ServiceType.pickUp],
          SalesmanServices.dropOffOnly => [ServiceType.dropOff],
        };

  // ---- Reading ----

  /// A salesman only sees the orders assigned to them.
  List<LaundryOrder> get visibleOrders => role.value == LaundryRole.salesman
      ? orders.where((order) => order.salesman == staffName).toList()
      : orders.toList();

  List<ClothItem> get allItems => [for (final order in orders) ...order.items];

  LaundryOrder? order(String id) =>
      orders.firstWhereOrNull((order) => order.id == id);

  StockTransfer? transfer(String id) =>
      transfers.firstWhereOrNull((transfer) => transfer.id == id);

  ClothItem? item(String id) =>
      allItems.firstWhereOrNull((item) => item.id == id);

  List<LaundryOrder> ordersOf(LaundryCustomer customer) =>
      orders.where((order) => order.customer.id == customer.id).toList();

  /// Finds orders by the exact Order ID or mobile number.
  List<LaundryOrder> track(String text) {
    final value = text.trim().toUpperCase().replaceAll(RegExp(r'[\s-]'), '');
    if (value.isEmpty) return [];
    return orders
        .where((order) =>
            order.id.replaceAll('-', '') == value ||
            order.customer.mobile == value)
        .toList();
  }

  /// Clothes counted as missing that nobody found or reported lost yet.
  List<ClothItem> unresolvedMissing(StockTransfer transfer) => [
        for (final id in transfer.missingIds)
          if (item(id) case final found? when !found.status.isIncident) found
      ];

  bool _isOnTheWay(ClothItem item) => transfers.any((transfer) =>
      transfer.itemIds.contains(item.id) &&
      !transfer.receivedIds.contains(item.id));

  /// Clothes that can go into a new transfer.
  List<ClothItem> transferable(
    StockLocation from,
    StockLocation to, {
    bool includeUntagged = false,
  }) =>
      allItems
          .where((item) =>
              switch ((from, to)) {
                (StockLocation.shop, StockLocation.factory) =>
                  item.status == ClothStatus.tagged ||
                      (includeUntagged &&
                          item.status == ClothStatus.receivedAtShop),
                (StockLocation.salesman, StockLocation.factory) =>
                  item.status == ClothStatus.collected,
                (StockLocation.factory, StockLocation.shop) =>
                  item.status == ClothStatus.completed,
                _ => false,
              } &&
              !_isOnTheWay(item))
          .toList();

  // ---- Changing ----

  void _updateItems(
      Iterable<String> ids, ClothItem Function(ClothItem item) change) {
    final wanted = ids.toSet();
    orders.assignAll([
      for (final order in orders)
        order.items.any((item) => wanted.contains(item.id))
            ? order.copyWith(items: [
                for (final item in order.items)
                  wanted.contains(item.id) ? change(item) : item,
              ])
            : order,
    ]);
  }

  void _updateOrder(String id, LaundryOrder Function(LaundryOrder) change) =>
      orders.assignAll([
        for (final order in orders) order.id == id ? change(order) : order,
      ]);

  void setStatus(Iterable<String> ids, ClothStatus status, {String note = ''}) {
    final change = StatusChange(
        status: status, at: DateTime.now(), by: staffName, note: note);
    _updateItems(ids, (item) => item.withStatus(change));
  }

  void saveCustomer(LaundryCustomer customer) {
    final index = customers.indexWhere((other) => other.id == customer.id);
    if (index < 0) {
      customers.insert(0, customer);
      return;
    }
    customers[index] = customer;
    orders.assignAll([
      for (final order in orders)
        order.customer.id == customer.id
            ? order.copyWith(customer: customer)
            : order,
    ]);
  }

  /// Why [mobile] can't be used for a customer, or null when it can.
  String? mobileProblem(String mobile, {String? exceptId}) {
    final number = mobile.trim();
    if (!RegExp(r'^01\d{9}$').hasMatch(number)) {
      return 'Enter 11 digits, starting with 01';
    }
    return customers.any(
            (customer) => customer.mobile == number && customer.id != exceptId)
        ? 'Another customer has this number'
        : null;
  }

  String get nextCustomerId => 'CUS-${101 + customers.length}';

  LaundryOrder createOrder({
    required LaundryCustomer customer,
    required ServiceType serviceType,
    required String serviceLocation,
    required DateTime orderDate,
    required DateTime tentativeDate,
    required List<ClothLine> lines,
    required double amountPaid,
    required bool servicePaid,
  }) {
    final id = 'ORD-${1001 + orders.length}';
    final created = StatusChange(
        status: ClothStatus.orderCreated, at: DateTime.now(), by: staffName);
    var number = 0;
    final order = LaundryOrder(
      id: id,
      customer: customer,
      serviceType: serviceType,
      serviceLocation: serviceLocation,
      salesman: staffName,
      orderDate: orderDate,
      tentativeDate: tentativeDate,
      lines: lines,
      items: [
        for (final (index, line) in lines.indexed)
          for (var i = 0; i < line.quantity; i++)
            ClothItem(
              id: '$id-${++number}',
              orderId: id,
              lineIndex: index,
              clothType: line.clothType,
              color: line.color,
              history: [created],
            ),
      ],
      amountPaid: amountPaid,
      servicePaid: servicePaid,
      rules: rules.value,
    );
    orders.insert(0, order);
    return order;
  }

  void changeDeliveryDate(String orderId, DateTime date) =>
      _updateOrder(orderId, (order) => order.copyWith(tentativeDate: date));

  void collectPayment(String orderId,
          {required double amount, required bool servicePaid}) =>
      _updateOrder(
          orderId,
          (order) => order.copyWith(
                amountPaid: order.amountPaid + amount,
                servicePaid: order.servicePaid || servicePaid,
              ));

  /// The shop counts in what the salesman collected or the customer brought.
  void receiveAtShop(String orderId, String location) {
    final order = this.order(orderId)!;
    final ids = {
      for (final item in order.items)
        if (item.status == ClothStatus.collected ||
            item.status == ClothStatus.orderCreated)
          if (!_isOnTheWay(item)) item.id
    };
    if (ids.isEmpty) return;
    final now = DateTime.now();
    transfers.insert(
        0,
        StockTransfer(
          id: _nextTransferId,
          from: StockLocation.salesman,
          to: StockLocation.shop,
          location: location,
          responsible: order.salesman,
          sentAt: now,
          itemIds: ids,
          receivedAt: now,
          receivedIds: ids,
        ));
    setStatus(ids, ClothStatus.receivedAtShop);
  }

  String get _nextTransferId => 'TRF-${501 + transfers.length}';

  int get nextTagNumber =>
      allItems.fold(2040, (highest, item) {
        final number = int.tryParse((item.tagId ?? '').split('-').last) ?? 0;
        return number > highest ? number : highest;
      }) +
      1;

  bool isTagUsed(String tag, {String? exceptItemId}) => allItems.any((item) =>
      item.id != exceptItemId &&
      item.tagId?.toUpperCase() == tag.trim().toUpperCase());

  /// [tags]: cloth id -> new Tag ID.
  void assignTags(Map<String, String> tags) {
    final now = DateTime.now();
    _updateItems(tags.keys, (item) {
      final tag = tags[item.id]!.trim().toUpperCase();
      final tagged = item.withTag(tag);
      return item.status == ClothStatus.receivedAtShop
          ? tagged.withStatus(StatusChange(
              status: ClothStatus.tagged, at: now, by: staffName, note: tag))
          : tagged;
    });
  }

  StockTransfer createTransfer({
    required StockLocation from,
    required StockLocation to,
    required String location,
    required String responsible,
    required Set<String> itemIds,
  }) {
    final transfer = StockTransfer(
      id: _nextTransferId,
      from: from,
      to: to,
      location: location,
      responsible: responsible,
      sentAt: DateTime.now(),
      itemIds: itemIds,
    );
    transfers.insert(0, transfer);
    if (to == StockLocation.factory) {
      setStatus(itemIds, ClothStatus.sentToFactory, note: location);
    }
    return transfer;
  }

  /// Counts [ids] in. What was sent but is not in [ids] becomes missing.
  void receiveTransfer(String transferId, Set<String> ids) {
    final index = transfers.indexWhere((t) => t.id == transferId);
    final transfer = transfers[index];
    transfers[index] = transfer.receive(ids, DateTime.now());
    setStatus(
        ids,
        transfer.to == StockLocation.factory
            ? ClothStatus.factoryReceived
            : ClothStatus.readyForDelivery,
        note: transfer.id);
  }

  void reportIncident(ClothItem item, ClothStatus type,
      {required String reason, required String department}) {
    incidents.insert(
        0,
        LaundryIncident(
          orderId: item.orderId,
          itemId: item.id,
          tagId: item.tagId,
          clothType: item.clothType,
          color: item.color,
          type: type,
          reason: reason,
          department: department,
          at: DateTime.now(),
          reportedBy: staffName,
        ));
    setStatus([item.id], type, note: reason);
  }

  /// Delivers everything that is ready. Returns how many clothes that were.
  int deliver(String orderId) {
    final ids = [
      for (final item in order(orderId)!.items)
        if (item.status == ClothStatus.readyForDelivery) item.id
    ];
    setStatus(ids, ClothStatus.delivered);
    return ids.length;
  }
}
