import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';
import 'package:flutterbase/features/user/domain/usecases/delete_user_usecase.dart';
import 'package:flutterbase/features/user/domain/usecases/get_users_usecase.dart';

class AdminUserController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final users = <User>[].obs;
  final filteredUsers = <User>[].obs;
  final _getUsersUseCase = sl<GetUsersUseCase>();
  final _deleteUserUseCase = sl<DeleteUserUseCase>();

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
    loadUsers(); // Load initial data

    // Listen to search input changes
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      performSearch();
    });
  }

  Future<void> loadUsers({int page = 1, int limit = 10}) async {
    try {
      isLoading.value = true;
      currentPage.value = page;
      itemsPerPage.value = limit;

      final params = {
        'page': page.toString(),
        'limit': limit.toString(),
        'search': searchQuery.value,
      };

      final result =
          (await _getUsersUseCase(authController.userId, params)).getOrThrow();

      if (result is Map<String, dynamic>) {
        users.value =
            (result['data'] as List).map((e) => User.fromJson(e)).toList();
        totalItems.value = result['total'] ?? users.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        users.value = (result as List).map((e) => User.fromJson(e)).toList();
        totalItems.value = users.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered users
      if (searchQuery.value.isEmpty) {
        filteredUsers.value = users.value;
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
      filteredUsers.value = users.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredUsers.value = users.where((user) {
        return user.name.toLowerCase().contains(query) ||
            user.email.toLowerCase().contains(query) ||
            user.username.toLowerCase().contains(query) ||
            (user.createdAt?.toString().toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredUsers.value = users.value;
    isSearching.value = false;
  }

  // Pagination methods
  void goToPage(int page) {
    if (page >= 1 && page <= totalPages.value) {
      loadUsers(page: page, limit: itemsPerPage.value);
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
    loadUsers(page: 1, limit: newLimit);
  }

  // Get paginated filtered results for display
  List<User> getPaginatedResults() {
    if (isSearching.value) {
      return filteredUsers.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredUsers.value.sublist(
        startIndex.clamp(0, filteredUsers.value.length),
        endIndex.clamp(0, filteredUsers.value.length),
      );
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredUsers.length} search results';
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
      (await _deleteUserUseCase(authController.userId, id)).getOrThrow();

      // Remove from local list
      users.removeWhere((item) => item.id == id);
      filteredUsers.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'User deleted successfully');

      // Refresh the current page
      loadUsers(page: currentPage.value, limit: itemsPerPage.value);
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
    await loadUsers(page: currentPage.value, limit: itemsPerPage.value);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

// class AdminUserController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final users = <User>[].obs;
//   final adminUserService = AdminUserRemoteDataSource();
//   final indexFormKey = GlobalKey<FormState>();
//   final pageController = TextEditingController();
//   final limitController = TextEditingController();
//   final searchController = TextEditingController();

//   Future<void> index() async {
//     final params = {
//       'page': pageController.text,
//       'limit': limitController.text,
//       'search': searchController.text,
//     };

//     try {
//       isLoading.value = true;
//       final result =
//           await adminUserService.index(authController.userId, params);

//       users.value = (result as List).map((e) => User.fromJson(e)).toList();
//       pageController.clear();
//       limitController.clear();
//       searchController.clear();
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
//     searchController.dispose();
//     super.onClose();
//   }
// }
