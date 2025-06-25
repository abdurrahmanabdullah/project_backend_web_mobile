import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_designation_service.dart';
import '../../models/designation.dart';

class AdminDesignationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final designations = <Designation>[].obs;
  final designation = Rxn<Designation>();
  final adminDesignationService = AdminDesignationService();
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
          await adminDesignationService.index(authController.userId, params);

      designations.value =
          (result as List).map((e) => Designation.fromJson(e)).toList();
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
          await adminDesignationService.delete(authController.userId, id);

      designation.value = Designation.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/designations');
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
