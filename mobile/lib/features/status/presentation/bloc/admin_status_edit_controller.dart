import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/status/domain/entities/status.dart';
import 'package:flutterbase/features/status/domain/usecases/get_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/update_status_usecase.dart';

class AdminStatusEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final status = Rxn<Status>();
  final _getStatusUseCase = sl<GetStatusUseCase>();
  final _updateStatusUseCase = sl<UpdateStatusUseCase>();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result =
          (await _getStatusUseCase(authController.userId, id)).getOrThrow();

      status.value = Status.fromJson(result);
      nameController.text = status.value?.name ?? '';
      nameController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> edit(String id) async {
    final params = {
      'name': nameController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _updateStatusUseCase(authController.userId, id, params))
              .getOrThrow();

      status.value = Status.fromJson(result);
      nameController.clear();
      Get.offAllNamed('/admin/statuses');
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
      // await adminStatusEditService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      // Redirect to list page
      Get.offAllNamed('/admin/admin-statuses');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
