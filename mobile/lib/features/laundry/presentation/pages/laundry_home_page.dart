import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/layout/admin_drawer.dart';
import 'package:flutterbase/core/common/widgets/layout/user_drawer.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_sheets.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/pages/customers_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/factory_stock_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/laundry_dashboard_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/more_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/orders_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/shop_stock_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/track_order_page.dart';
import 'package:flutterbase/features/laundry/presentation/pages/transfers_page.dart';

class _Tab {
  final String label;
  final IconData icon;
  final Widget view;
  final bool canCreateOrder;

  const _Tab(this.label, this.icon, this.view, {this.canCreateOrder = false});
}

const _dashboard = _Tab(
    'Dashboard', Icons.dashboard_outlined, LaundryDashboardView(),
    canCreateOrder: true);
const _orders = _Tab('Orders', Icons.receipt_long_outlined, OrdersView(),
    canCreateOrder: true);
const _customers = _Tab('Customers', Icons.people_outline, CustomersView());
const _shop = _Tab('Shop', Icons.sell_outlined, ShopStockView());
const _factory = _Tab('Factory', Icons.factory_outlined, FactoryStockView());
const _transfers =
    _Tab('Transfers', Icons.local_shipping_outlined, TransfersView());
const _track = _Tab('Track', Icons.search, TrackOrderView());
const _more = _Tab('More', Icons.more_horiz, MoreView());

List<_Tab> _tabsFor(LaundryRole role) => switch (role) {
      LaundryRole.admin => const [
          _dashboard,
          _orders,
          _factory,
          _transfers,
          _more
        ],
      LaundryRole.salesman => const [_dashboard, _orders, _customers, _track],
      LaundryRole.shopManager => const [_shop, _transfers, _orders],
      LaundryRole.factoryManager => const [_factory, _transfers],
      LaundryRole.customer => const [_track],
    };

/// Start of the laundry screens. The tabs depend on the role.
class LaundryHomePage extends StatelessWidget {
  const LaundryHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final isAdmin = Get.find<AuthController>().userRole.value == 'admin';
    final colors = LaundryColors.of(context);

    return Obx(() {
      final role = controller.role.value;
      final tabs = _tabsFor(role);
      final index = controller.tabIndex.value.clamp(0, tabs.length - 1);

      return Scaffold(
        drawer: isAdmin ? const AdminDrawer() : const UserDrawer(),
        appBar: AppBar(
          title: Text(index == 0 ? 'Laundry' : tabs[index].label),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ActionChip(
                tooltip: 'Change role',
                avatar: Icon(roleIcon(role), size: 18, color: colors.primary),
                label: Text(role.label),
                labelStyle: TextStyle(
                    color: colors.primary, fontWeight: FontWeight.w700),
                backgroundColor: colors.tint(colors.primary),
                side: BorderSide.none,
                shape: const StadiumBorder(),
                onPressed: () => showRoleSheet(context),
              ),
            ),
          ],
        ),
        body: controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : KeyedSubtree(
                key: ValueKey('$role-$index'), child: tabs[index].view),
        floatingActionButton: tabs[index].canCreateOrder && controller.canSell
            ? FloatingActionButton.extended(
                onPressed: () => Get.toNamed('/laundry/orders/create'),
                backgroundColor: colors.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                icon: const Icon(Icons.add),
                label: const Text('New order'),
              )
            : null,
        bottomNavigationBar: tabs.length < 2
            ? null
            : NavigationBar(
                selectedIndex: index,
                onDestinationSelected: controller.tabIndex.call,
                destinations: [
                  for (final tab in tabs)
                    NavigationDestination(
                        icon: Icon(tab.icon), label: tab.label),
                ],
              ),
      );
    });
  }
}
