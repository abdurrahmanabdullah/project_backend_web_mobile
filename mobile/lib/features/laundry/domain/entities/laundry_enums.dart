enum LaundryRole {
  admin('Admin'),
  salesman('Salesman'),
  shopManager('Shop Manager'),
  factoryManager('Factory Manager'),
  customer('Customer');

  final String label;

  const LaundryRole(this.label);
}

enum ServiceType {
  pickUp('Pick-up'),
  dropOff('Drop-off');

  final String label;

  const ServiceType(this.label);
}

/// Status of one single cloth.
enum ClothStatus {
  orderCreated('Order Created'),
  collected('Collected'),
  receivedAtShop('Received at Shop'),
  tagged('Tagged'),
  sentToFactory('Sent to Factory'),
  factoryReceived('Factory Received'),
  processing('Processing'),
  incomplete('Incomplete'),
  completed('Completed'),
  readyForDelivery('Ready for Delivery'),
  delivered('Delivered'),
  lost('Lost'),
  damaged('Damaged');

  final String label;

  const ClothStatus(this.label);

  bool get isIncident => this == lost || this == damaged;

  bool get isFinished =>
      this == completed || this == readyForDelivery || this == delivered;

  bool get isAtFactory =>
      this == factoryReceived || this == processing || this == incomplete;
}

/// Worked out from the statuses of the clothes, never set by hand.
enum OrderStatus {
  created('Order Created'),
  collected('Collected'),
  atShop('At Shop'),
  sentToFactory('Sent to Factory'),
  processing('Processing'),
  partialCompletion('Partial Completion'),
  completed('Completed'),
  readyForDelivery('Ready for Delivery'),
  delivered('Delivered'),
  lostOrDamaged('Lost / Damaged');

  final String label;

  const OrderStatus(this.label);
}

enum PaymentStatus {
  unpaid('Unpaid'),
  partiallyPaid('Partially paid'),
  paid('Paid');

  final String label;

  const PaymentStatus(this.label);
}

enum StockLocation {
  salesman('Salesman'),
  shop('Shop'),
  factory('Factory');

  final String label;

  const StockLocation(this.label);
}
