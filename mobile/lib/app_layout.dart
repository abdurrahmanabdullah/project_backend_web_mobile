import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/app_drawer.dart';
import 'widgets/app_navigation.dart';
import 'widgets/admin_drawer.dart';
import 'widgets/admin_navigation.dart';
import 'widgets/user_drawer.dart';
import 'widgets/user_navigation.dart';
import '../controllers/auth_controller.dart';
import 'widgets/footer.dart';
import 'widgets/admin_footer.dart';
import 'widgets/user_footer.dart';

class AppLayout extends StatelessWidget {
  final Widget child;
  final bool isAdmin;
  final bool isUser;

  const AppLayout({
    Key? key,
    required this.child,
    this.isAdmin = false,
    this.isUser = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        // 🔥 FIX: Use GetBuilder for safer state management
        child: GetBuilder<AuthController>(
          init: AuthController(),
          builder: (authController) => _buildAppBar(authController),
        ),
      ),
      drawer: GetBuilder<AuthController>(
        init: AuthController(),
        builder: (authController) => _buildDrawer(authController),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  child,
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: _buildFooter(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(AuthController authController) {
    if (isAdmin) {
      return const AdminNavigationBar();
    } else if (isUser && authController.isAuthenticated.value) {
      return const UserNavigationBar();
    } else {
      return const AppNavigationBar();
    }
  }

  Widget _buildDrawer(AuthController authController) {
    if (isAdmin) {
      return const AdminDrawer();
    } else if (isUser && authController.isAuthenticated.value) {
      return const UserDrawer();
    } else {
      return const AppDrawer();
    }
  }

  Widget _buildFooter() {
    if (isAdmin) {
      return const AdminFooter();
    } else if (isUser) {
      return const UserFooter();
    } else {
      return const AppFooter();
    }
  }
}
