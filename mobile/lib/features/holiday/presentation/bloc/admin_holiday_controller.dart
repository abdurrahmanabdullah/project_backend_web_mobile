import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/holiday/domain/entities/holiday.dart';
import 'package:flutterbase/features/holiday/domain/usecases/delete_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/get_holidays_usecase.dart';

class AdminHolidayController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final holidays = <Holiday>[].obs;
  final filteredHolidays = <Holiday>[].obs;
  final holiday = Rxn<Holiday>();
  final _getHolidaysUseCase = sl<GetHolidaysUseCase>();
  final _deleteHolidayUseCase = sl<DeleteHolidayUseCase>();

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

      final result = (await _getHolidaysUseCase(
        authController.userId,
        {
          'page': page.toString(),
          'limit': limit.toString(),
        },
      ))
          .getOrThrow();

      if (result is Map<String, dynamic>) {
        holidays.value =
            (result['data'] as List).map((e) => Holiday.fromJson(e)).toList();
        totalItems.value = result['total'] ?? holidays.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        holidays.value =
            (result as List).map((e) => Holiday.fromJson(e)).toList();
        totalItems.value = holidays.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered holidays
      if (searchQuery.value.isEmpty) {
        filteredHolidays.value = holidays.value;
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
      filteredHolidays.value = holidays.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredHolidays.value = holidays.where((holiday) {
        return holiday.name.toLowerCase().contains(query) ||
            holiday.date.toLowerCase().contains(query);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredHolidays.value = holidays.value;
    isSearching.value = false;
  }

  void searchHolidays() {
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
  List<Holiday> getPaginatedResults() {
    if (isSearching.value) {
      return filteredHolidays.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredHolidays.value.sublist(
        startIndex.clamp(0, filteredHolidays.value.length),
        endIndex.clamp(0, filteredHolidays.value.length),
      );
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredHolidays.length} search results';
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
      (await _deleteHolidayUseCase(authController.userId, id)).getOrThrow();

      // Remove from local list
      holidays.removeWhere((item) => item.id == id);
      filteredHolidays.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'Holiday deleted successfully');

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
// class AdminHolidayController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final holidays = <Holiday>[].obs;
//   final holiday = Rxn<Holiday>();
//   final adminHolidayService = AdminHolidayRemoteDataSource();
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
//           await adminHolidayService.index(authController.userId, params);

//       holidays.value =
//           (result as List).map((e) => Holiday.fromJson(e)).toList();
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
//           await adminHolidayService.delete(authController.userId, id);

//       holiday.value = Holiday.fromJson(result);
//       pageController.clear();
//       limitController.clear();
//       Get.offAllNamed('/admin/holidays');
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
