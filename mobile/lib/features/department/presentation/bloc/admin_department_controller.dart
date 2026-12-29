import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/department/domain/usecases/delete_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/get_departments_usecase.dart';

class AdminDepartmentController extends GetxController {
  final isLoading = true.obs;
  final authController = Get.find<AuthController>();
  final _getDepartmentsUseCase = sl<GetDepartmentsUseCase>();
  final _deleteDepartmentUseCase = sl<DeleteDepartmentUseCase>();

  final departments = <Department>[].obs;
  final filteredDepartments = <Department>[].obs;
  final error = Rxn<String>();

  // Form controllers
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
    loadDepartments(); // Load initial data

    // Listen to search input changes
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      performSearch();
    });
  }

  Future<void> loadDepartments({int page = 1, int limit = 4}) async {
    try {
      isLoading.value = true;
      error.value = null;
      currentPage.value = page;
      itemsPerPage.value = limit;

      final result = (await _getDepartmentsUseCase(authController.userId, {
        'page': page.toString(),
        'limit': limit.toString(),
      }))
          .getOrThrow();

      if (result is Map<String, dynamic>) {
        departments.value = (result['data'] as List)
            .map((e) => Department.fromJson(e))
            .toList();
        totalItems.value = result['total'] ?? departments.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        departments.value =
            (result as List).map((e) => Department.fromJson(e)).toList();
        totalItems.value = departments.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered departments
      if (searchQuery.value.isEmpty) {
        filteredDepartments.value = departments.value;
      } else {
        performSearch();
      }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load departments: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void performSearch() {
    if (searchQuery.value.isEmpty) {
      filteredDepartments.value = departments.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredDepartments.value = departments.where((dept) {
        return dept.name.toLowerCase().contains(query) ||
            (dept.createdAt?.toString().toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredDepartments.value = departments.value;
    isSearching.value = false;
  }

  // Pagination methods
  void goToPage(int page) {
    if (page >= 1 && page <= totalPages.value) {
      loadDepartments(page: page, limit: itemsPerPage.value);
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
    loadDepartments(page: 1, limit: newLimit);
  }

  // Get paginated filtered results for display
  // List<Department> getPaginatedResults() {
  //   if (isSearching.value) {
  //     return filteredDepartments.value;
  //   } else {
  //     final startIndex = (currentPage.value - 1) * itemsPerPage.value;
  //     final endIndex = startIndex + itemsPerPage.value;
  //     return filteredDepartments.value.sublist(
  //         startIndex.clamp(0, filteredDepartments.value.length),
  //         endIndex.clamp(0, filteredDepartments.value.length));
  //   }
  // }
  List<Department> getPaginatedResults() {
    if (isSearching.value) {
      return filteredDepartments.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredDepartments.value.sublist(
          startIndex.clamp(0, filteredDepartments.value.length),
          endIndex.clamp(0, filteredDepartments.value.length));
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredDepartments.length} search results';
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
      (await _deleteDepartmentUseCase(authController.userId, id)).getOrThrow();

      // Remove from local list
      departments.removeWhere((item) => item.id == id);
      filteredDepartments.removeWhere((item) => item.id == id);

      Get.snackbar(
        'Success',
        'Department deleted successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Refresh the current page
      loadDepartments(page: currentPage.value, limit: itemsPerPage.value);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete department: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refresh() async {
    searchController.clear();
    searchQuery.value = '';
    isSearching.value = false;
    await loadDepartments(page: currentPage.value, limit: itemsPerPage.value);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
// class AdminDepartmentController extends GetxController {
//   final isLoading = true.obs; // Start with loading true
//   final authController = Get.find<AuthController>();
//   final adminDepartmentService = AdminDepartmentRemoteDataSource();

//   final departments = <Department>[].obs;
//   final filteredDepartments = <Department>[].obs;
//   final error = Rxn<String>(); // For storing error messages

//   final searchController = TextEditingController();

//   @override
//   void onInit() {
//     super.onInit();
//     loadDepartments();
//     searchController.addListener(_handleSearchChanges);
//   }

//   Future<void> loadDepartments() async {
//     try {
//       isLoading.value = true;
//       error.value = null;
//       print('[DEBUG] Loading departments...');

//       final result =
//           await adminDepartmentService.index(authController.userId, {});
//       print('[DEBUG] API response: $result');

//       if (result is List) {
//         print('[DEBUG] Received ${result.length} departments');

//         final parsedDepartments = result.map((e) {
//           try {
//             return Department.fromJson(e);
//           } catch (e) {
//             print('[ERROR] Failed to parse department: $e');
//             throw Exception('Failed to parse department data: $e');
//           }
//         }).toList();

//         departments.assignAll(parsedDepartments);
//         filteredDepartments.assignAll(departments);

//         print('[DEBUG] Successfully loaded ${departments.length} departments');
//       } else {
//         error.value = 'Invalid data format received from server';
//         print('[ERROR] $error.value');
//       }
//     } catch (e) {
//       error.value = e.toString();
//       print('[ERROR] Failed to load departments: $e');

//       Get.snackbar(
//         'Error',
//         'Failed to load departments: ${e.toString()}',
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//         duration: const Duration(seconds: 5),
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> delete(String id) async {
//     try {
//       isLoading.value = true;
//       print('[DEBUG] Deleting department $id...');

//       await adminDepartmentService.delete(authController.userId, id);

//       departments.removeWhere((dept) => dept.id == id);
//       filteredDepartments.removeWhere((dept) => dept.id == id);

//       print('[DEBUG] Department $id deleted successfully');

//       Get.snackbar(
//         'Success',
//         'Department deleted successfully',
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.green,
//         colorText: Colors.white,
//       );
//     } catch (e) {
//       print('[ERROR] Failed to delete department: $e');

//       Get.snackbar(
//         'Error',
//         'Failed to delete department: ${e.toString()}',
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void searchDepartments(String query) {
//     print('[DEBUG] Searching with query: $query');

//     if (query.isEmpty) {
//       filteredDepartments.assignAll(departments);
//       print('[DEBUG] Reset to all departments');
//       return;
//     }

//     filteredDepartments.assignAll(departments.where((dept) {
//       final nameMatch = dept.name.toLowerCase().contains(query.toLowerCase());
//       print('[DEBUG] Checking department ${dept.name} - match: $nameMatch');
//       return nameMatch;
//     }).toList());

//     print('[DEBUG] Found ${filteredDepartments.length} matching departments');
//   }

//   void clearSearch() {
//     print('[DEBUG] Clearing search');
//     searchController.clear();
//     filteredDepartments.assignAll(departments);
//   }

//   void _handleSearchChanges() {
//     if (searchController.text.isEmpty) {
//       clearSearch();
//     }
//   }

//   @override
//   void onClose() {
//     searchController.removeListener(_handleSearchChanges);
//     searchController.dispose();
//     super.onClose();
//   }
// }
/// ----mine code
// class AdminDepartmentController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();
//   final adminDepartmentService = AdminDepartmentRemoteDataSource();

//   final departments = <Department>[].obs;
//   final filteredDepartments = <Department>[].obs;
//   final department = Rxn<Department>();

//   final searchController = TextEditingController();

//   @override
//   void onInit() {
//     super.onInit();
//     index();
//     // Listen to search controller changes
//     searchController.addListener(() {
//       if (searchController.text.isEmpty) {
//         clearSearch();
//       }
//     });
//   }

//   Future<void> index() async {
//     try {
//       isLoading.value = true;
//       final result =
//           await adminDepartmentService.index(authController.userId, {});

//       departments
//           .assignAll((result as List).map((e) => Department.fromJson(e)));
//       filteredDepartments.assignAll(departments);
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         e.toString(),
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> delete(String id) async {
//     try {
//       isLoading.value = true;
//       await adminDepartmentService.delete(authController.userId, id);
//       departments.removeWhere((dept) => dept.id == id);
//       filteredDepartments.removeWhere((dept) => dept.id == id);
//       Get.snackbar(
//         'Success',
//         'Department deleted successfully',
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.green,
//         colorText: Colors.white,
//       );
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         e.toString(),
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void searchDepartments(String query) {
//     if (query.isEmpty) {
//       filteredDepartments.assignAll(departments);
//     } else {
//       filteredDepartments.assignAll(departments
//           .where((dept) =>
//               dept.name?.toLowerCase().contains(query.toLowerCase()) ?? false)
//           .toList());
//     }
//   }

//   void clearSearch() {
//     searchController.clear();
//     filteredDepartments.assignAll(departments);
//   }

//   @override
//   void onClose() {
//     searchController.dispose();
//     super.onClose();
//   }
// }
///--old code
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../auth_controller.dart';
// import '../../services/admin_department_service.dart';
// import '../../models/department.dart';

// class AdminDepartmentController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final departments = <Department>[].obs;
//   final department = Rxn<Department>();
//   final adminDepartmentService = AdminDepartmentRemoteDataSource();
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
//           await adminDepartmentService.index(authController.userId, params);

//       departments.value =
//           (result as List).map((e) => Department.fromJson(e)).toList();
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
//           await adminDepartmentService.delete(authController.userId, id);

//       department.value = Department.fromJson(result);
//       pageController.clear();
//       limitController.clear();
//       Get.offAllNamed('/admin/departments');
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
