import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/designation/domain/entities/designation.dart';
import 'package:flutterbase/features/designation/domain/usecases/delete_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designations_usecase.dart';

class AdminDesignationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final designations = <Designation>[].obs;
  final filteredDesignations = <Designation>[].obs;
  final designation = Rxn<Designation>();
  final _getDesignationsUseCase = sl<GetDesignationsUseCase>();
  final _deleteDesignationUseCase = sl<DeleteDesignationUseCase>();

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

      final result = (await _getDesignationsUseCase(authController.userId, {
        'page': page.toString(),
        'limit': limit.toString(),
      }))
          .getOrThrow();

      if (result is Map<String, dynamic>) {
        designations.value = (result['data'] as List)
            .map((e) => Designation.fromJson(e))
            .toList();
        totalItems.value = result['total'] ?? designations.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        designations.value =
            (result as List).map((e) => Designation.fromJson(e)).toList();
        totalItems.value = designations.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered designations
      if (searchQuery.value.isEmpty) {
        filteredDesignations.value = designations.value;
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
      filteredDesignations.value = designations.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredDesignations.value = designations.where((designation) {
        return designation.name.toLowerCase().contains(query) ||
            designation.departmentId.toLowerCase().contains(query) ||
            designation.createdAt.toString().toLowerCase().contains(query);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredDesignations.value = designations.value;
    isSearching.value = false;
  }

  void searchDesignations() {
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
  List<Designation> getPaginatedResults() {
    if (isSearching.value) {
      return filteredDesignations.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredDesignations.value.sublist(
          startIndex.clamp(0, filteredDesignations.value.length),
          endIndex.clamp(0, filteredDesignations.value.length));
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredDesignations.length} search results';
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
      (await _deleteDesignationUseCase(authController.userId, id)).getOrThrow();

      // Remove from local list
      designations.removeWhere((item) => item.id == id);
      filteredDesignations.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'Designation deleted successfully');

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
// class AdminDesignationController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final designations = <Designation>[].obs;
//   final designation = Rxn<Designation>();
//   final adminDesignationService = AdminDesignationRemoteDataSource();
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
//           await adminDesignationService.index(authController.userId, params);

//       designations.value =
//           (result as List).map((e) => Designation.fromJson(e)).toList();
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
//           await adminDesignationService.delete(authController.userId, id);

//       designation.value = Designation.fromJson(result);
//       pageController.clear();
//       limitController.clear();
//       Get.offAllNamed('/admin/designations');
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
