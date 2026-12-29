import 'package:get/get.dart';

import 'package:flutterbase/features/department/presentation/pages/create_department_page.dart';
import 'package:flutterbase/features/department/presentation/pages/edit_department_page.dart';
import 'package:flutterbase/features/designation/presentation/pages/create_designation_page.dart';
import 'package:flutterbase/features/designation/presentation/pages/edit_designation_page.dart';
import 'package:flutterbase/features/holiday/presentation/pages/create_holiday_page.dart';
import 'package:flutterbase/features/holiday/presentation/pages/edit_holiday_page.dart';
import 'package:flutterbase/features/status/presentation/pages/create_status_page.dart';
import 'package:flutterbase/features/status/presentation/pages/edit_status_page.dart';
import 'package:flutterbase/features/work_schedule/presentation/pages/create_work_schedule_page.dart';
import 'package:flutterbase/features/work_schedule/presentation/pages/edit_work_schedule_page.dart';

final List<GetPage> adminFeatureRoutes = [
  GetPage(
    name: '/admin/statuses/create',
    page: () => const AdminApplicationStatusCreatePage(),
  ),
  GetPage(
    name: '/admin/statuses/edit/:id',
    page: () => AdminApplicationStatusEditPage(id: Get.parameters['id'] ?? ''),
  ),
  GetPage(
    name: '/admin/departments/create',
    page: () => const AdminDepartmentsCreatePage(),
  ),
  GetPage(
    name: '/admin/departments/edit/:id',
    page: () => AdminDepartmentsEditPage(id: Get.parameters['id'] ?? ''),
  ),
  GetPage(
    name: '/admin/designations/create',
    page: () => const AdminDesignationCreatePage(),
  ),
  GetPage(
    name: '/admin/designations/edit/:id',
    page: () => AdminDesignationEditPage(id: Get.parameters['id'] ?? ''),
  ),
  GetPage(
    name: '/admin/work-schedules/create',
    page: () => const AdminWorkSchedulesCreatePage(),
  ),
  GetPage(
    name: '/admin/work-schedules/edit/:id',
    page: () => AdminWorkSchedulesEditPage(id: Get.parameters['id'] ?? ''),
  ),
  GetPage(
    name: '/admin/holidays/create',
    page: () => const AdminHolidaysCreatePage(),
  ),
  GetPage(
    name: '/admin/holidays/edit/:id',
    page: () => AdminHolidaysEditPage(id: Get.parameters['id'] ?? ''),
  ),
];
