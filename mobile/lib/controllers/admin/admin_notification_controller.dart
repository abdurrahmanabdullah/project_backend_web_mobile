import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_notification_service.dart';
import '../../models/app_notification.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_notification_service.dart';
// import '../../models/notification.dart' as AppNotification;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminNotificationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final notifications = <AppNotification>[].obs; // ✅ Fixed here
  final adminNotificationService = AdminNotificationService();
  final indexFormKey = GlobalKey<FormState>();
  final pageController = TextEditingController(text: '1');
  final limitController = TextEditingController(text: '20');

  @override
  void onInit() {
    super.onInit();
    index(); // ✅ Fetch notifications when controller initializes
  }

  Future<void> index() async {
    final params = {
      'page': pageController.text.isEmpty ? '1' : pageController.text,
      'limit': limitController.text.isEmpty ? '20' : limitController.text,
    };

    try {
      isLoading.value = true;
      print("Fetching notifications...");
      final result =
          await adminNotificationService.index(authController.userId, params);

      print("Fetched data: $result"); // Debugging

      notifications.value = (result as List)
          .map((e) => AppNotification.fromJson(e)) // ✅ Fixed here
          .toList();

      pageController.clear();
      limitController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
      print("Error fetching notifications: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    limitController.dispose();
    super.onClose();
  }
}

// class AdminNotificationController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final notifications = <Notification>[].obs;
//   final adminNotificationService = AdminNotificationService();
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
//   final adminNotificationService = AdminNotificationService();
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
