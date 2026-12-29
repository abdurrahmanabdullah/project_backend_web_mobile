import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authController.logout,
          ),
        ],
      ),
      body: Center(
        child: Obx(() => Text(
              'Welcome, ${authController.user.value?.name ?? ""}',
              style: const TextStyle(fontSize: 24),
            )),
      ),
    );
  }
}
