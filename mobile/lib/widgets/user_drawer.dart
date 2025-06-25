import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/menu_config.dart';

class UserDrawer extends StatelessWidget {
  const UserDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue[600],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                Text(
                  'User Panel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // 🔥 FIX: Use userDrawer menu items
          ...MenuConfig.userDrawer
              .map(
                (item) => _buildDrawerItem(item),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(MenuItem? item) {
    if (item == null) return const SizedBox();

    if (item.children?.isNotEmpty ?? false) {
      return ExpansionTile(
        leading: item.icon != null ? Icon(item.icon) : null,
        title: Text(item.label ?? ''),
        children: (item.children ?? [])
            .map((child) => _buildDrawerItem(child))
            .toList(),
      );
    }

    return ListTile(
      leading: item.icon != null ? Icon(item.icon) : null,
      title: Text(item.label ?? ''),
      onTap: () => Get.toNamed(item.route ?? '/'),
    );
  }
}
