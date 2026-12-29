import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/attendance/domain/entities/daily_attendance.dart';
import 'package:flutterbase/features/attendance/domain/usecases/delete_attendance_usecase.dart';
import 'package:flutterbase/features/attendance/domain/usecases/get_attendances_usecase.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

class AdminAttendanceController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final attendances = <DailyAttendance>[].obs;
  final filteredAttendances = <DailyAttendance>[].obs;
  final attendance = Rxn<DailyAttendance>();
  final _getAttendancesUseCase = sl<GetAttendancesUseCase>();
  final _deleteAttendanceUseCase = sl<DeleteAttendanceUseCase>();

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

      final result = (await _getAttendancesUseCase(authController.userId, {
        'page': page.toString(),
        'limit': limit.toString(),
      }))
          .getOrThrow();

      if (result is Map<String, dynamic>) {
        attendances.value = (result['data'] as List)
            .map((e) => DailyAttendance.fromJson(e))
            .toList();
        totalItems.value = result['total'] ?? attendances.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        attendances.value =
            (result as List).map((e) => DailyAttendance.fromJson(e)).toList();
        totalItems.value = attendances.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered attendances
      if (searchQuery.value.isEmpty) {
        filteredAttendances.value = attendances.value;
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
      filteredAttendances.value = attendances.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredAttendances.value = attendances.where((attendance) {
        return attendance.userId.toLowerCase().contains(query) ||
            attendance.status.toLowerCase().contains(query) ||
            attendance.date.toLowerCase().contains(query) ||
            (attendance.checkInTime?.toLowerCase().contains(query) ?? false) ||
            (attendance.checkOutTime?.toLowerCase().contains(query) ?? false) ||
            (attendance.user?.name?.toLowerCase().contains(query) ?? false) ||
            (attendance.user?.email?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredAttendances.value = attendances.value;
    isSearching.value = false;
  }

  void searchAttendances() {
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
  List<DailyAttendance> getPaginatedResults() {
    if (isSearching.value) {
      return filteredAttendances.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredAttendances.value.sublist(
          startIndex.clamp(0, filteredAttendances.value.length),
          endIndex.clamp(0, filteredAttendances.value.length));
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredAttendances.length} search results';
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
      (await _deleteAttendanceUseCase(authController.userId, id)).getOrThrow();

      // Remove from local list
      attendances.removeWhere((item) => item.id == id);
      filteredAttendances.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'Attendance record deleted successfully');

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
// class AdminAttendanceController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final attendances = <DailyAttendance>[].obs;
//   final attendance = Rxn<DailyAttendance>();
//   final adminAttendanceService = AdminAttendanceRemoteDataSource();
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
//           await adminAttendanceService.index(authController.userId, params);

//       attendances.value =
//           (result as List).map((e) => DailyAttendance.fromJson(e)).toList();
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
//           await adminAttendanceService.delete(authController.userId, id);

//       attendance.value = DailyAttendance.fromJson(result);
//       pageController.clear();
//       limitController.clear();
//       Get.offAllNamed('/admin/attendances');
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
