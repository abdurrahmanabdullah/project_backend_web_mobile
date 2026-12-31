import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';

class LaundryDrawer extends StatelessWidget {
  const LaundryDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final colors = LaundryColors.of(context);
    return Drawer(
      backgroundColor: colors.surface,
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: colors.tint(colors.primary),
                child: Icon(Icons.person_outline, color: colors.primary),
              ),
              title: Text(auth.user.value?.name ?? 'Account',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(auth.user.value?.email ?? ''),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(colors.isDark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined),
              title: Text(colors.isDark ? 'Light mode' : 'Dark mode'),
              onTap: Get.find<ThemeController>().changeTheme,
            ),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.logout, color: colors.red),
              title: Text('Log out', style: TextStyle(color: colors.red)),
              onTap: auth.logout,
            ),
          ],
        ),
      ),
    );
  }
}
