import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_department_service.dart';
import '../../models/department.dart';

class AdminDepartmentController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final departments = <Department>[].obs;
  final department = Rxn<Department>();
  final adminDepartmentService = AdminDepartmentService();
  final indexFormKey = GlobalKey<FormState>();
  final pageController = TextEditingController();
  final limitController = TextEditingController();

  Future<void> index() async {
    final params = {
      'page': pageController.text,
      'limit': limitController.text,
    };

    try {
      isLoading.value = true;
      final result =
          await adminDepartmentService.index(authController.userId, params);

      departments.value =
          (result as List).map((e) => Department.fromJson(e)).toList();
      pageController.clear();
      limitController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      final result =
          await adminDepartmentService.delete(authController.userId, id);

      department.value = Department.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/departments');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    limitController.dispose();
    super.onClose();
  }
}
