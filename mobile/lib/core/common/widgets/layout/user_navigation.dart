import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/config/menu_config.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';

class UserNavigationBar extends StatelessWidget implements PreferredSizeWidget {
  const UserNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color iconColor = isDarkMode ? Colors.white : const Color(0xFF0EA5E9);
    final double appBarHeight = 65.0;
    final isMobile = MediaQuery.of(context).size.width <= 600;

    return PreferredSize(
      preferredSize: Size.fromHeight(appBarHeight),
      child: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF4B5563) : Colors.white,
          border: const Border(
            bottom: BorderSide(
              color: Color(0xFF4B5563),
              width: 0.5,
            ),
          ),
        ),
        child: AppBar(
          automaticallyImplyLeading: false,
          toolbarHeight: appBarHeight,
          // backgroundColor: const Color(0xFF1F2937),
          backgroundColor: isDarkMode ? const Color(0xFF1F2937) : Colors.white,

          // backgroundColor: Colors.transparent, // use container color
          elevation: 0, // no shadow
          titleSpacing: 0,
          title: Container(
            height: appBarHeight,
            padding: const EdgeInsets.only(left: 72, right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (!isMobile)
                  Text(
                    '',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  )
                else
                  const SizedBox(),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        isDarkMode ? Icons.light_mode : Icons.dark_mode,
                        color: iconColor,
                        size: 24,
                      ),
                      onPressed: () {
                        final themeController = Get.find<ThemeController>();
                        themeController.changeTheme();
                      },
                    ),
                    const SizedBox(width: 8),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        IconButton(
                          icon: Icon(Icons.notifications,
                              color: iconColor, size: 24),
                          onPressed: () => _showNotificationDropdown(context),
                        ),
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: const Text(
                              '3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    if (!isMobile)
                      ...MenuConfig.userNavigation
                          .map(
                            (item) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: TextButton(
                                onPressed: () =>
                                    Get.toNamed(item?.route ?? '/'),
                                child: Text(
                                  item?.label ?? '',
                                  style: TextStyle(
                                    color: isDarkMode
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    Obx(() {
                      if (!authController.isAuthenticated.value) {
                        return _buildAuthButtons(isDarkMode);
                      }
                      return _buildUserProfile(
                          context, authController, isDarkMode);
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthButtons(bool isDarkMode) {
    return Row(
      children: [
        TextButton(
          onPressed: () => Get.toNamed('/login'),
          child: Text(
            'Login',
            style: TextStyle(
              color: isDarkMode ? Colors.white : const Color(0xFF0EA5E9),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () => Get.toNamed('/register'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0EA5E9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          child: const Text(
            'Register',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildUserProfile(
      BuildContext context, AuthController authController, bool isDarkMode) {
    return PopupMenuButton<int>(
      offset: const Offset(0, 60),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isDarkMode ? const Color(0xFF4B5563) : Colors.grey.shade300,
        ),
      ),
      itemBuilder: (context) => [
        PopupMenuItem<int>(
          enabled: false,
          child: SizedBox(
            width: 250,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                        authController.user.value?.image ??
                            'https://via.placeholder.com/150',
                      ),
                      radius: 20,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          authController.user.value?.name ?? "User",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                        Text(
                          authController.user.value?.email ?? "Email",
                          style: TextStyle(
                            fontSize: 12,
                            color: isDarkMode
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(),
                _buildProfileMenuItem(
                  context,
                  icon: Icons.person,
                  text: 'Profile',
                  onTap: () => Get.toNamed('/user/profile'),
                ),
                _buildProfileMenuItem(
                  context,
                  icon: Icons.settings,
                  text: 'Settings',
                  onTap: () => Get.toNamed('/user/settings'),
                ),
                _buildProfileMenuItem(
                  context,
                  icon: Icons.logout,
                  text: 'Logout',
                  isLogout: true,
                  onTap: () => authController.logout(),
                ),
              ],
            ),
          ),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(
                authController.user.value?.image ??
                    'https://via.placeholder.com/150',
              ),
              radius: 20,
            ),
            if (MediaQuery.of(context).size.width > 600) ...[
              const SizedBox(width: 12),
              Text(
                authController.user.value?.name ?? "User",
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                  fontSize: 16,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProfileMenuItem(
    BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(
              icon,
              color: isLogout
                  ? Colors.red
                  : isDarkMode
                      ? Colors.white
                      : Colors.black,
              size: 22,
            ),
            const SizedBox(width: 16),
            Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: isLogout
                    ? Colors.red
                    : isDarkMode
                        ? Colors.white
                        : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showNotificationDropdown(BuildContext context) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx + size.width - 250,
        offset.dy + size.height,
        offset.dx + size.width,
        offset.dy,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: Theme.of(context).dividerColor,
        ),
      ),
      items: [
        PopupMenuItem(
          enabled: false,
          child: SizedBox(
            width: 250,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notifications',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Divider(),
                _buildNotificationItem('1. Profile update required'),
                _buildNotificationItem('2. Leave request approved'),
                _buildNotificationItem('3. New message received'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(65);
}

// class UserNavigationBar extends StatelessWidget implements PreferredSizeWidget {
//   const UserNavigationBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width <= 600;

//     return AppBar(
//       backgroundColor: Colors.blue[50],
//       elevation: 2,
//       title: Text('User Panel'),
//       actions: [
//         if (!isMobile)
//           ...MenuConfig.userNavigation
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
//         // 🔥 FIX: Use GetBuilder for safer state management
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
