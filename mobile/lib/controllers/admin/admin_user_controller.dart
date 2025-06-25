import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_user_service.dart';
import '../../models/user.dart';

class AdminUserController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final users = <User>[].obs;
  final adminUserService = AdminUserService();
  final indexFormKey = GlobalKey<FormState>();
  final pageController = TextEditingController();
  final limitController = TextEditingController();
  final searchController = TextEditingController();

  Future<void> index() async {
    final params = {
      'page': pageController.text,
      'limit': limitController.text,
      'search': searchController.text,
    };

    try {
      isLoading.value = true;
      final result =
          await adminUserService.index(authController.userId, params);

      users.value = (result as List).map((e) => User.fromJson(e)).toList();
      pageController.clear();
      limitController.clear();
      searchController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      // Add your delete logic here
      // await adminUserService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      await index(); // Refresh the list
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    limitController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
