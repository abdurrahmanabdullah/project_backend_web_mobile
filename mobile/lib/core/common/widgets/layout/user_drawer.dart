import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/config/menu_config.dart';

class UserDrawer extends StatelessWidget {
  const UserDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : const Color(0xFF0EA5E9);
    final Color backgroundColor =
        isDarkMode ? const Color(0xFF0D1C30) : Colors.white;
    final Color borderColor =
        isDarkMode ? const Color(0xFF4B5563) : Colors.grey.shade200;

    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          // color: const Color(0xFF0D1C30), // Your desired dark blue color
          border: Border.all(
            color: Colors.grey.shade700, // Customize border color as needed
            width: 1,
          ),
        ),
        child: Column(
          children: [
            // Header section with Leave Hub text aligned right
            Container(
              height: 64,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: borderColor)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => _navigateTo('/user/dashboard'),
                    child: Row(
                      children: [
                        Image.network(
                          'https://i.ibb.co/h14cwB5p/logo.png',
                          height: 30,
                          width: 30,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Leave Hub',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Drawer items
            Expanded(
              child: ListView(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                children: [
                  ...MenuConfig.userDrawer
                      .map((item) => _buildDrawerItem(item, isDarkMode))
                      .toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateTo(String route) {
    // Close drawer first if it's open
    Navigator.of(Get.context!).pop();

    // Check if we're already on this route
    if (Get.currentRoute == route) return;

    // Use offNamed until to remove all previous routes
    Get.offNamedUntil(route, (route) => false);
  }

  Widget _buildDrawerItem(MenuItem? item, bool isDarkMode) {
    if (item == null) return const SizedBox();

    final bool isActive = Get.currentRoute == item.route;
    final Color activeColor = const Color(0xFF0EA5E9);
    final Color textColor = isDarkMode ? Colors.white : Colors.grey.shade800;
    final Color hoverColor =
        isDarkMode ? const Color(0x334B5563) : const Color(0xFFE0F2FE);
    final Color iconColor = isActive ? activeColor : textColor;

    if (item.children?.isNotEmpty ?? false) {
      return Theme(
        data: Theme.of(Get.context!).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: item.icon != null ? Icon(item.icon, color: iconColor) : null,
          title: Text(
            item.label ?? '',
            style: TextStyle(color: isActive ? activeColor : textColor),
          ),
          children: (item.children ?? [])
              .map((child) => _buildDrawerItem(child, isDarkMode))
              .toList(),
          tilePadding: const EdgeInsets.symmetric(horizontal: 8),
          collapsedIconColor: textColor,
          iconColor: textColor,
        ),
      );
    }

    return InkWell(
      onTap: () => _navigateTo(item.route ?? '/'),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: isActive ? hoverColor : null,
        ),
        child: ListTile(
          leading: item.icon != null ? Icon(item.icon, color: iconColor) : null,
          title: Text(
            item.label ?? '',
            style: TextStyle(color: isActive ? activeColor : textColor),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          hoverColor: hoverColor,
        ),
      ),
    );
  }
}
// class UserDrawer extends StatelessWidget {
//   const UserDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         children: [
//           DrawerHeader(
//             decoration: BoxDecoration(
//               color: Colors.blue[600],
//             ),
//             child: const Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Icon(
//                   Icons.person,
//                   size: 40,
//                   color: Colors.white,
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'User Panel',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // 🔥 FIX: Use userDrawer menu items
//           ...MenuConfig.userDrawer
//               .map(
//                 (item) => _buildDrawerItem(item),
//               )
//               .toList(),
//         ],
//       ),
//     );
//   }

//   Widget _buildDrawerItem(MenuItem? item) {
//     if (item == null) return const SizedBox();

//     if (item.children?.isNotEmpty ?? false) {
//       return ExpansionTile(
//         leading: item.icon != null ? Icon(item.icon) : null,
//         title: Text(item.label ?? ''),
//         children: (item.children ?? [])
//             .map((child) => _buildDrawerItem(child))
//             .toList(),
//       );
//     }

//     return ListTile(
//       leading: item.icon != null ? Icon(item.icon) : null,
//       title: Text(item.label ?? ''),
//       onTap: () => Get.toNamed(item.route ?? '/'),
//     );
//   }
// }
