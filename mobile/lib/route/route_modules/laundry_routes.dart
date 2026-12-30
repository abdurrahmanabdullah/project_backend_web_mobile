import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/pages/assign_tags_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/business_rules_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/create_order_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/create_transfer_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/customer_form_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/customers_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/incidents_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/laundry_home_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/order_details_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/receipt_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/shop_stock_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/track_order_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/transfer_details_page.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

GetPage _page(String name, Widget Function(String id) page) => GetPage(
      name: name,
      page: () => LaundryTheme(child: page(Get.parameters['id'] ?? '')),
    );

/// Open to everyone, without logging in.
final List<GetPage> laundryPublicRoutes = [
  _page('/track-order', (_) => const TrackOrderPage()),
];

final List<GetPage> laundryRoutes = [
  _page('/laundry', (_) => const LaundryHomePage()),
  _page('/laundry/orders/create', (_) => const CreateOrderPage()),
  _page('/laundry/orders/view/:id', (id) => OrderDetailsPage(id: id)),
  _page('/laundry/receipt/:id', (id) => ReceiptPage(id: id)),
  _page('/laundry/customers', (_) => const CustomersPage()),
  _page('/laundry/customers/create', (_) => const CustomerFormPage()),
  _page('/laundry/customers/view/:id', (id) => CustomerDetailsPage(id: id)),
  _page('/laundry/customers/edit/:id', (id) => CustomerFormPage(id: id)),
  _page('/laundry/shop', (_) => const ShopStockPage()),
  _page('/laundry/tags/:id', (id) => AssignTagsPage(orderId: id)),
  _page(
    '/laundry/transfers/create',
    (_) => CreateTransferPage(
      initialFrom: Get.parameters['from'] == 'factory'
          ? StockLocation.factory
          : StockLocation.shop,
    ),
  ),
  _page('/laundry/transfers/view/:id', (id) => TransferDetailsPage(id: id)),
  _page('/laundry/incidents', (_) => const IncidentsPage()),
  _page('/laundry/rules', (_) => const BusinessRulesPage()),
];
