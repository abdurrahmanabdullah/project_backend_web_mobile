import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_admin_dashboard_usecase.dart';

class DashboardController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();
  final stats = const DashboardStats().obs;
  final _getDashboardUseCase = sl<GetAdminDashboardUseCase>();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result =
          (await _getDashboardUseCase(authController.userId)).getOrThrow();
      stats.value = DashboardStats.fromJson(result);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
