import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/config/menu_config.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: const Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ...MenuConfig.drawer
              .map(
                (item) => _buildDrawerItem(item),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(MenuItem? item) {
    // Notice we're marking item as nullable
    if (item == null) return const SizedBox(); // Null check first

    if (item.children?.isNotEmpty ?? false) {
      return ExpansionTile(
        leading: item.icon != null ? Icon(item.icon) : null,
        title: Text(item.label ?? ''), // Use null-aware operator
        children: (item.children ?? [])
            .map((child) => _buildDrawerItem(child))
            .toList(),
      );
    }

    return ListTile(
      leading: item.icon != null ? Icon(item.icon) : null,
      title: Text(item.label ?? ''), // Use null-aware operator
      onTap: () => Get.toNamed(item.route ?? '/'),
    );
  }
}
