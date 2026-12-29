import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';
import 'package:flutterbase/features/late_application/domain/usecases/delete_late_application_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/get_late_applications_usecase.dart';

class AdminLateApplicationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final lateApplications = <LateApplication>[].obs;
  final filteredLateApplications = <LateApplication>[].obs;
  final _getLateApplicationsUseCase = sl<GetLateApplicationsUseCase>();
  final _deleteLateApplicationUseCase = sl<DeleteLateApplicationUseCase>();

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

      final result = (await _getLateApplicationsUseCase(authController.userId, {
        'page': page.toString(),
        'limit': limit.toString(),
      }))
          .getOrThrow();

      if (result is Map<String, dynamic>) {
        lateApplications.value = (result['data'] as List)
            .map((e) => LateApplication.fromJson(e))
            .toList();
        totalItems.value = result['total'] ?? lateApplications.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        lateApplications.value =
            (result as List).map((e) => LateApplication.fromJson(e)).toList();
        totalItems.value = lateApplications.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered late applications
      if (searchQuery.value.isEmpty) {
        filteredLateApplications.value = lateApplications.value;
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
      filteredLateApplications.value = lateApplications.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredLateApplications.value = lateApplications.where((application) {
        return application.userId.toLowerCase().contains(query) ||
            application.reason.toLowerCase().contains(query) ||
            application.statusId.toLowerCase().contains(query) ||
            application.date.toLowerCase().contains(query) ||
            application.createdAt.toString().toLowerCase().contains(query) ||
            application.updatedAt.toString().toLowerCase().contains(query);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredLateApplications.value = lateApplications.value;
    isSearching.value = false;
  }

  void searchLateApplications() {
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
  List<LateApplication> getPaginatedResults() {
    if (isSearching.value) {
      return filteredLateApplications.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredLateApplications.value.sublist(
          startIndex.clamp(0, filteredLateApplications.value.length),
          endIndex.clamp(0, filteredLateApplications.value.length));
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredLateApplications.length} search results';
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
      (await _deleteLateApplicationUseCase(authController.userId, id))
          .getOrThrow();

      // Remove from local list
      lateApplications.removeWhere((item) => item.id == id);
      filteredLateApplications.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'Late application deleted successfully');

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
