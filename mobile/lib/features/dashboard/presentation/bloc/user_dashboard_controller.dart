import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_user_dashboard_usecase.dart';

class UserDashboardController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();
  final stats = const DashboardStats().obs;
  final _getDashboardUseCase = sl<GetUserDashboardUseCase>();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = (await _getDashboardUseCase()).getOrThrow();
      stats.value = DashboardStats.fromJson(result);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
