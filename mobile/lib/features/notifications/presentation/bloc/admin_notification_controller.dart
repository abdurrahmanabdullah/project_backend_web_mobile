import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/notifications/domain/entities/app_notification.dart';
import 'package:flutterbase/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:flutterbase/features/notifications/domain/usecases/get_notifications_usecase.dart';

// import '../../models/notification.dart' as AppNotification;

class AdminNotificationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();
  final searchFocusNode = FocusNode();
  final notifications = <AppNotification>[].obs;
  final filteredNotifications = <AppNotification>[].obs;
  final notification = Rxn<AppNotification>();
  final _getNotificationsUseCase = sl<GetNotificationsUseCase>();
  final _deleteNotificationUseCase = sl<DeleteNotificationUseCase>();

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
    loadNotifications(); // Load initial data

    // Listen to search input changes
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      performSearch();
    });
  }

  Future<void> loadNotifications({int page = 1, int limit = 3}) async {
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
          (await _getNotificationsUseCase(authController.userId, params))
              .getOrThrow();

      if (result is Map<String, dynamic>) {
        notifications.value = (result['data'] as List)
            .map((e) => AppNotification.fromJson(e))
            .toList();
        totalItems.value = result['total'] ?? notifications.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      } else {
        notifications.value =
            (result as List).map((e) => AppNotification.fromJson(e)).toList();
        totalItems.value = notifications.length;
        totalPages.value = (totalItems.value / itemsPerPage.value).ceil();
      }

      // Initialize filtered notifications
      if (searchQuery.value.isEmpty) {
        filteredNotifications.value = notifications.value;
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
      filteredNotifications.value = notifications.value;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      final query = searchQuery.value.toLowerCase();

      filteredNotifications.value = notifications.where((notification) {
        return notification.title.toLowerCase().contains(query) ||
            (notification.message?.toLowerCase().contains(query) ?? false) ||
            notification.type.toLowerCase().contains(query) ||
            (notification.createdAt?.toString().toLowerCase().contains(query) ??
                false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredNotifications.value = notifications.value;
    isSearching.value = false;
  }

  void searchNotifications() {
    performSearch();
  }

  // Pagination methods
  void goToPage(int page) {
    if (page >= 1 && page <= totalPages.value) {
      loadNotifications(page: page, limit: itemsPerPage.value);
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
    loadNotifications(page: 1, limit: newLimit);
  }

  // Get paginated filtered results for display
  List<AppNotification> getPaginatedResults() {
    if (isSearching.value) {
      return filteredNotifications.value;
    } else {
      final startIndex = (currentPage.value - 1) * itemsPerPage.value;
      final endIndex = startIndex + itemsPerPage.value;
      return filteredNotifications.value.sublist(
        startIndex.clamp(0, filteredNotifications.value.length),
        endIndex.clamp(0, filteredNotifications.value.length),
      );
    }
  }

  String getPaginationText() {
    if (isSearching.value) {
      return 'Showing ${filteredNotifications.length} search results';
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
      (await _deleteNotificationUseCase(authController.userId, id))
          .getOrThrow();

      // Remove from local list
      notifications.removeWhere((item) => item.id == id);
      filteredNotifications.removeWhere((item) => item.id == id);

      Get.snackbar('Success', 'Notification deleted successfully');

      // Refresh the current page
      loadNotifications(page: currentPage.value, limit: itemsPerPage.value);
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
    await loadNotifications(page: currentPage.value, limit: itemsPerPage.value);
  }

  @override
  void onClose() {
    searchFocusNode.dispose(); // Don't forget to dispose
    searchController.dispose();
    super.onClose();
  }
}
// class AdminNotificationController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final notifications = <Notification>[].obs;
//   final adminNotificationService = AdminNotificationRemoteDataSource();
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
//           await adminNotificationService.index(authController.userId, params);

//       notifications.value =
// (result as List).map((e) => AppNotification.Notification.fromJson(e)).cast<Notification>().toList();
//       pageController.clear();
//       limitController.clear();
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

// class AdminNotificationController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final notifications = <AppNotification>[].obs;
//   final adminNotificationService = AdminNotificationRemoteDataSource();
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
//           await adminNotificationService.index(authController.userId, params);

//       notifications.value =
//           (result as List).map((e) => AppNotification.fromJson(e)).toList();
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
//       // Add your delete logic here
//       // await adminNotificationService.delete(id);
//       Get.snackbar('Success', 'Item deleted successfully');
//       await index(); // Refresh the list
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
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
