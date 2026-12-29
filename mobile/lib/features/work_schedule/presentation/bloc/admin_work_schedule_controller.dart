import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/work_schedule/domain/entities/work_schedule.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/delete_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/get_work_schedules_usecase.dart';

class AdminWorkScheduleController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final workSchedules = <WorkSchedule>[].obs;
  final filteredWorkSchedules = <WorkSchedule>[].obs;
  final workSchedule = Rxn<WorkSchedule>();
  final _getWorkSchedulesUseCase = sl<GetWorkSchedulesUseCase>();
  final _deleteWorkScheduleUseCase = sl<DeleteWorkScheduleUseCase>();

  // Form controllers
  final indexFormKey = GlobalKey<FormState>();
  final searchController = TextEditingController();

  // Pagination variables
  final currentPage = 1.obs;
  final itemsPerPage = 10.obs;
  final totalItems = 0.obs;
  final totalPages = 0.obs;

  // Search variables
  final searchQuery = ''.obs;
  final isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    index(); // Load initial data

    // Listen to search input changes
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      performSearch();
    });
  }

  Future<void> index({int page = 1, int limit = 10}) async {
    try {
      isLoading.value = true;
      currentPage.value = page;
      itemsPerPage.value = limit;

      final result = (await _getWorkSchedulesUseCase(
        authController.userId,
        {
          'page': page.toString(),
          'limit': limit.toString(),
        },
      ))
          .getOrThrow();

      if (result is Map<String, dynamic>) {
        workSchedules.value = (result['data'] as List)
            .map((e) => WorkSchedule.fromJson(e))
            .toList();
        totalItems.value = result['total'] ?? workSchedules.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        workSchedules.value =
            (result as List).map((e) => WorkSchedule.fromJson(e)).toList();
        totalItems.value = workSchedules.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered work schedules
      if (searchQuery.value.isEmpty) {
        filteredWorkSchedules.value = workSchedules.value;
      } else {
        performSearch();
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void performSearch() {
    if (searchQuery.value.isEmpty) {
      filteredWorkSchedules.value = workSchedules.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredWorkSchedules.value = workSchedules.where((schedule) {
        return schedule.name.toLowerCase().contains(query) ||
            schedule.startTime.toLowerCase().contains(query) ||
            schedule.endTime.toLowerCase().contains(query) ||
            schedule.breakDurationMinutes.toString().contains(query);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredWorkSchedules.value = workSchedules.value;
    isSearching.value = false;
  }

  void searchWorkSchedules() {
    performSearch();
  }

  // Pagination methods
  void goToPage(int page) {
    if (page >= 1 && page <= totalPages.value) {
      index(page: page, limit: itemsPerPage.value);
    }
  }

  void nextPage() {
    if (currentPage.value < totalPages.value) {
      goToPage(currentPage.value + 1);
    }
  }

  void previousPage() {
    if (currentPage.value > 1) {
      goToPage(currentPage.value - 1);
    }
  }

  void changeItemsPerPage(int newLimit) {
    itemsPerPage.value = newLimit;
    index(page: 1, limit: newLimit);
  }

  // Get paginated filtered results for display
  List<WorkSchedule> getPaginatedResults() {
    if (isSearching.value) {
      return filteredWorkSchedules.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredWorkSchedules.value.sublist(
        startIndex.clamp(0, filteredWorkSchedules.value.length),
        endIndex.clamp(0, filteredWorkSchedules.value.length),
      );
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredWorkSchedules.length} search results';
    } else {
      final start = ((currentPage.value - 1) * itemsPerPage.value) + 1;
      final end = (currentPage.value * itemsPerPage.value > totalItems.value)
          ? totalItems.value
          : currentPage.value * itemsPerPage.value;
      return 'Showing $start to $end of ${totalItems.value} results';
    }
  }

  bool get canGoNext =>
      currentPage.value < totalPages.value && !isSearching.value;
  bool get canGoPrevious => currentPage.value > 1 && !isSearching.value;

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      (await _deleteWorkScheduleUseCase(authController.userId, id))
          .getOrThrow();

      // Remove from local list
      workSchedules.removeWhere((item) => item.id == id);
      filteredWorkSchedules.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'Work schedule deleted successfully');

      // Refresh the current page
      index(page: currentPage.value, limit: itemsPerPage.value);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refresh() async {
    searchController.clear();
    searchQuery.value = '';
    isSearching.value = false;
    await index(page: currentPage.value, limit: itemsPerPage.value);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
// class AdminWorkScheduleController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final workSchedules = <WorkSchedule>[].obs;
//   final workSchedule = Rxn<WorkSchedule>();
//   final adminWorkScheduleService = AdminWorkScheduleRemoteDataSource();
//   final indexFormKey = GlobalKey<FormState>();
//   final pageController = TextEditingController();
//   final limitController = TextEditingController();

//   Future<void> index() async {
//     final params = {
//       'page': pageController.text,
//       'limit': limitController.text,
//     };

//     try {
//       isLoading.value = true;
//       final result =
//           await adminWorkScheduleService.index(authController.userId, params);

//       workSchedules.value =
//           (result as List).map((e) => WorkSchedule.fromJson(e)).toList();
//       pageController.clear();
//       limitController.clear();
//     } catch (e) {
//       Get.snackbar('Error', e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> delete(String id) async {
//     try {
//       isLoading.value = true;
//       final result =
//           await adminWorkScheduleService.delete(authController.userId, id);

//       workSchedule.value = WorkSchedule.fromJson(result);
//       pageController.clear();
//       limitController.clear();
//       Get.offAllNamed('/admin/work-schedules');
//     } catch (e) {
//       Get.snackbar('Error', e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     pageController.dispose();
//     limitController.dispose();
//     super.onClose();
//   }
// }
