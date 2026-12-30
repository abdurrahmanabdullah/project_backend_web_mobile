import 'package:flutterbase/features/laundry/domain/entities/laundry_customer.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_incident.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/domain/entities/stock_transfer.dart';

class LaundryData {
  final List<LaundryCustomer> customers;
  final List<LaundryOrder> orders;
  final List<StockTransfer> transfers;
  final List<LaundryIncident> incidents;

  const LaundryData({
    required this.customers,
    required this.orders,
    required this.transfers,
    required this.incidents,
  });
}
