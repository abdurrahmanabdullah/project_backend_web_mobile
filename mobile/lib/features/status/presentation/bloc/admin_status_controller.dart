import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/status/domain/entities/status.dart';
import 'package:flutterbase/features/status/domain/usecases/delete_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/get_statuses_usecase.dart';

class AdminStatusController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final statuses = <Status>[].obs;
  final status = Rxn<Status>();
  final _getStatusesUseCase = sl<GetStatusesUseCase>();
  final _deleteStatusUseCase = sl<DeleteStatusUseCase>();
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
      final result = (await _getStatusesUseCase(authController.userId, params))
          .getOrThrow();

      statuses.value = (result as List).map((e) => Status.fromJson(e)).toList();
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
          (await _deleteStatusUseCase(authController.userId, id)).getOrThrow();

      status.value = Status.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/statuses');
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
