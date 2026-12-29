import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/config/menu_config.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

class AppNavigationBar extends StatelessWidget implements PreferredSizeWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final isMobile = MediaQuery.of(context).size.width <= 600;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      title: Text('Time Tracking'),
      actions: [
        if (!isMobile)
          // Fix null safety issue with conditional access and null checks
          ...MenuConfig.navigation
              .map(
                (item) => TextButton(
                  onPressed: () => Get.toNamed(item?.route ?? '/'),
                  child: Text(
                    item?.label ?? '', // Use conditional access here
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              )
              .toList(),
        const SizedBox(width: 10),
        Obx(() {
          return authController.isAuthenticated.value
              ? _buildUserAvatar(authController)
              : _buildAuthButtons();
        }),
        const SizedBox(width: 20),
      ],
    );
  }

  Widget _buildAuthButtons() {
    return Row(
      children: [
        ElevatedButton.icon(
          onPressed: () => Get.toNamed('/login'),
          icon: const Icon(Icons.login, size: 16),
          label: const Text('Login'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(width: 10),
        OutlinedButton.icon(
          onPressed: () => Get.toNamed('/register'),
          icon: const Icon(Icons.person_add, size: 16),
          label: const Text('Register'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.blue,
            side: const BorderSide(color: Colors.blue),
          ),
        ),
      ],
    );
  }

  Widget _buildUserAvatar(AuthController authController) {
    return PopupMenuButton<int>(
      icon: CircleAvatar(
        backgroundImage: NetworkImage(
          authController.user.value?.image ?? 'https://via.placeholder.com/150',
        ),
        radius: 20,
      ),
      itemBuilder: (context) => [
        PopupMenuItem<int>(
          value: 0,
          child: Column(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(
                  authController.user.value?.image ??
                      'https://via.placeholder.com/150',
                ),
                radius: 25,
              ),
              const SizedBox(height: 8),
              Text(authController.user.value?.name ?? "User"),
              Text(authController.user.value?.email ?? "Email"),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<int>(
          value: 1,
          child: const Row(
            children: [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 10),
              Text("Logout"),
            ],
          ),
          onTap: () => authController.logout(),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
// class AppNavigationBar extends StatelessWidget implements PreferredSizeWidget {
//   const AppNavigationBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width <= 600;

//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 2,
//       title: Text('time'),
//       actions: [
//         if (!isMobile)
//           ...MenuConfig.navigation
//               .map(
//                 (item) => TextButton(
//                   onPressed: () => Get.toNamed(item?.route ?? '/'),
//                   child: Text(
//                     item?.label ?? '',
//                     style: const TextStyle(color: Colors.black),
//                   ),
//                 ),
//               )
//               .toList(),
//         const SizedBox(width: 10),
//         // 🔥 FIX: Use GetBuilder instead of Obx for safer state management
//         GetBuilder<AuthController>(
//           init: AuthController(),
//           builder: (authController) {
//             return authController.isAuthenticated.value
//                 ? _buildUserAvatar(authController)
//                 : _buildAuthButtons();
//           },
//         ),
//         const SizedBox(width: 20),
//       ],
//     );
//   }

//   Widget _buildAuthButtons() {
//     return Row(
//       children: [
//         ElevatedButton.icon(
//           onPressed: () => Get.toNamed('/login'),
//           icon: const Icon(Icons.login, size: 16),
//           label: const Text('Login'),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue,
//             foregroundColor: Colors.white,
//           ),
//         ),
//         const SizedBox(width: 10),
//         OutlinedButton.icon(
//           onPressed: () => Get.toNamed('/register'),
//           icon: const Icon(Icons.person_add, size: 16),
//           label: const Text('Register'),
//           style: OutlinedButton.styleFrom(
//             foregroundColor: Colors.blue,
//             side: const BorderSide(color: Colors.blue),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildUserAvatar(AuthController authController) {
//     return PopupMenuButton<int>(
//       icon: CircleAvatar(
//         backgroundImage: NetworkImage(
//           authController.user.value?.image ?? 'https://via.placeholder.com/150',
//         ),
//         radius: 20,
//       ),
//       itemBuilder: (context) => [
//         PopupMenuItem<int>(
//           value: 0,
//           child: Column(
//             children: [
//               CircleAvatar(
//                 backgroundImage: NetworkImage(
//                   authController.user.value?.image ??
//                       'https://via.placeholder.com/150',
//                 ),
//                 radius: 25,
//               ),
//               const SizedBox(height: 8),
//               Text(authController.user.value?.name ?? "User"),
//               Text(authController.user.value?.email ?? "Email"),
//             ],
//           ),
//         ),
//         const PopupMenuDivider(),
//         PopupMenuItem<int>(
//           value: 1,
//           child: const Row(
//             children: [
//               Icon(Icons.logout, color: Colors.red),
//               SizedBox(width: 10),
//               Text("Logout"),
//             ],
//           ),
//           onTap: () => authController.logout(),
//         ),
//       ],
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }
