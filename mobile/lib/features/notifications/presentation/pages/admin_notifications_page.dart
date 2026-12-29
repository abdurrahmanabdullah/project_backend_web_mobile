import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/notifications/presentation/bloc/admin_notification_controller.dart';

class AdminNotificationsPage extends StatelessWidget {
  const AdminNotificationsPage({super.key});

  void _showDeleteDialog(String id, AdminNotificationController controller) {
    Get.dialog(
      AlertDialog(
        title:
            const Text('Confirm Delete', style: TextStyle(color: Colors.black)),
        content: const Text(
          'Are you sure you want to delete this notification?',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel', style: TextStyle(color: Colors.black)),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.delete(id);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminNotificationController());
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final iconColor = isDark ? Colors.white : Colors.black;
    final hoverColor = isDark ? const Color(0xFF1E3A8A) : Colors.blue[50];
    final headerTextColor = Colors.white;

    return AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width > 800 ? 20 : 10,
                vertical: 30,
              ),
              child: Column(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isMobile = constraints.maxWidth < 600;
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              bool isMobile = constraints.maxWidth < 600;
                              if (isMobile) {
                                return Column(
                                  children: [
                                    SizedBox(
                                      height: 48,
                                      child: TextField(
                                        controller: controller.searchController,
                                        decoration: InputDecoration(
                                          hintText: 'Search',
                                          hintStyle: TextStyle(
                                              color: isDark
                                                  ? Colors.white70
                                                  : Colors.black54),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                              color: Colors.grey[300]!,
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                              color: Colors.grey[300]!,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                              color: Color(0xFF0891B2),
                                              width: 2,
                                            ),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 14,
                                          ),
                                          prefixIcon: Icon(Icons.search,
                                              size: 20, color: iconColor),
                                          filled: true,
                                          fillColor: isDark
                                              ? Colors.grey[800]
                                              : Colors.grey[50],
                                        ),
                                        style: TextStyle(color: textColor),
                                        onChanged: (value) {
                                          controller.searchQuery.value = value;
                                          controller.performSearch();
                                        },
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 48,
                                      child: InkWell(
                                        onTap: controller.performSearch,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFF0891B2),
                                                Color(0xFF1D4ED8),
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.1),
                                                blurRadius: 4,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 14,
                                          ),
                                          child: const Center(
                                            child: Text(
                                              'Search',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 48,
                                      child: InkWell(
                                        onTap: () => Get.toNamed(
                                            '/admin/notifications/create'),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 14,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFF0891B2),
                                                Color(0xFF1D4ED8),
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.1),
                                                blurRadius: 4,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: const Center(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Icons.add,
                                                    size: 20,
                                                    color: Colors.white),
                                                SizedBox(width: 8),
                                                Text(
                                                  'Create New',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                return Row(
                                  children: [
                                    Row(
                                      // mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          width: constraints.maxWidth > 1200
                                              ? 300
                                              : 250,
                                          height: 52,
                                          child: TextField(
                                            controller:
                                                controller.searchController,
                                            decoration: InputDecoration(
                                              hintText: 'Search',
                                              hintStyle: TextStyle(
                                                color: isDark
                                                    ? Colors.white70
                                                    : Colors.black54,
                                              ),
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: BorderSide
                                                    .none, // 👈 No border line
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                borderSide: BorderSide.none,
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                borderSide: BorderSide.none,
                                              ),
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 16,
                                              ),
                                              prefixIcon: Icon(Icons.search,
                                                  size: 20, color: iconColor),
                                              filled: true,
                                              fillColor: isDark
                                                  ? const Color(0xFF1F2937)
                                                  : Colors.grey[50],
                                            ),
                                            style: TextStyle(color: textColor),
                                            onChanged: (value) {
                                              controller.searchQuery.value =
                                                  value;
                                              controller.performSearch();
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        SizedBox(
                                          height: 40, // ↓ Reduced height
                                          width: 100,
                                          child: InkWell(
                                            onTap: controller.performSearch,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    Color(0xFF0891B2),
                                                    Color(0xFF1D4ED8),
                                                  ],
                                                  begin: Alignment.centerLeft,
                                                  end: Alignment.centerRight,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.1),
                                                    blurRadius: 4,
                                                    offset: const Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical:
                                                    10, // ↓ Reduced from 14 to 10
                                              ),
                                              child: const Center(
                                                child: Text(
                                                  'Search',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Expanded(child: SizedBox()),
                                    SizedBox(
                                      height: 40, // ↓ Reduced height
                                      child: InkWell(
                                        onTap: () => Get.toNamed(
                                            '/admin/notifications/create'),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFF0891B2),
                                                Color(0xFF1D4ED8),
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.1),
                                                blurRadius: 4,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 24,
                                            vertical:
                                                10, // ↓ Reduced from 14 to 10
                                          ),
                                          child: const Center(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Icons.add,
                                                    size: 18,
                                                    color: Colors
                                                        .white), // ↓ optional size tweak
                                                SizedBox(width: 8),
                                                Text(
                                                  'Create New',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Obx(() => controller.isSearching.value
                      ? Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color:
                                isDark ? const Color(0xFF0D1C30) : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.info_outline,
                                  color: Colors.blue[600], size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Showing search results for "${controller.searchQuery.value}"',
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: controller.clearSearch,
                                child: Text('Clear',
                                    style: TextStyle(
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black)),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink()),
                  Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF0D1C30) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Obx(() {
                      if (controller.isLoading.value) {
                        return const SizedBox(
                          height: 400,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final dataToShow = controller.filteredNotifications;

                      if (dataToShow.isEmpty) {
                        return SizedBox(
                          height: 400,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  controller.isSearching.value
                                      ? Icons.search_off
                                      : Icons.notifications_none_outlined,
                                  size: 64,
                                  color: isDark
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  controller.isSearching.value
                                      ? 'No notifications found for "${controller.searchQuery.value}"'
                                      : 'No notifications available',
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                                if (controller.isSearching.value) ...[
                                  const SizedBox(height: 16),
                                  TextButton(
                                    onPressed: controller.clearSearch,
                                    child: Text('Clear Search',
                                        style: TextStyle(
                                            color: isDark
                                                ? Colors.white
                                                : Colors.black)),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      }

                      return Column(
                        children: [
                          SizedBox(
                              width: double.infinity,
                              child: Scrollbar(
                                thumbVisibility: true,
                                trackVisibility: true,
                                thickness: 5,
                                radius: const Radius.circular(4),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  physics: const ClampingScrollPhysics(),
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minWidth:
                                          MediaQuery.of(context).size.width,
                                    ),
                                    child: Theme(
                                      data: Theme.of(context).copyWith(
                                        dataTableTheme: DataTableThemeData(
                                          headingRowColor: MaterialStateProperty
                                              .resolveWith<Color?>(
                                            (Set<MaterialState> states) {
                                              return isDark
                                                  ? const Color(0xFF374151)
                                                  : null; // Return null for light mode to use custom gradient
                                            },
                                          ),
                                          headingTextStyle: TextStyle(
                                            color: headerTextColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                          ),
                                          dataRowColor: MaterialStateProperty
                                              .resolveWith<Color?>(
                                            (Set<MaterialState> states) {
                                              if (states.contains(
                                                  MaterialState.hovered)) {
                                                return hoverColor;
                                              }
                                              return isDark
                                                  ? const Color(0xFF0D1C30)
                                                  : Colors.white;
                                            },
                                          ),
                                          dataTextStyle: TextStyle(
                                            color: textColor,
                                          ),
                                          dividerThickness: 0,
                                          dataRowMinHeight: 64,
                                          dataRowMaxHeight: 72,
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient: isDark
                                                ? null
                                                : LinearGradient(
                                                    colors: [
                                                      const Color(0xFF0891B2),
                                                      const Color(0xFF1D4ED8),
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  ),
                                          ),
                                          child: DataTable(
                                            showCheckboxColumn: false,
                                            columnSpacing: 0,
                                            horizontalMargin: 0,
                                            columns: [
                                              DataColumn(
                                                label: Container(
                                                  width: 120,
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? const Color(
                                                            0xFF374151)
                                                        : Colors.transparent,
                                                    borderRadius:
                                                        const BorderRadius.only(
                                                      topLeft:
                                                          Radius.circular(12),
                                                    ),
                                                  ),
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(Icons.person_outline,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('USER ID',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              //  Theme(
                                              //   data: Theme.of(context).copyWith(
                                              //     dataTableTheme: DataTableThemeData(
                                              //       headingRowColor: MaterialStateProperty
                                              //           .resolveWith<Color?>(
                                              //         (Set<MaterialState> states) {
                                              //           return isDark
                                              //               ? const Color(0xFF374151)
                                              //               : Colors.blue;
                                              //         },
                                              //       ),
                                              //       headingTextStyle: TextStyle(
                                              //         color: headerTextColor,
                                              //         fontWeight: FontWeight.w600,
                                              //         fontSize: 13,
                                              //       ),
                                              //       dataRowColor: MaterialStateProperty
                                              //           .resolveWith<Color?>(
                                              //         (Set<MaterialState> states) {
                                              //           if (states.contains(
                                              //               MaterialState.hovered)) {
                                              //             return hoverColor;
                                              //           }
                                              //           return isDark
                                              //               ? const Color(0xFF0D1C30)
                                              //               : Colors.white;
                                              //         },
                                              //       ),
                                              //       dataTextStyle: TextStyle(
                                              //         color: textColor,
                                              //       ),
                                              //       dividerThickness: 0,
                                              //       dataRowMinHeight: 64,
                                              //       dataRowMaxHeight: 72,
                                              //     ),
                                              //   ),
                                              //   child: ClipRRect(
                                              //     borderRadius: BorderRadius.circular(12),
                                              //     child: DataTable(
                                              //       showCheckboxColumn: false,
                                              //       columnSpacing: 0,
                                              //       horizontalMargin: 0,
                                              //       columns: [
                                              //         DataColumn(
                                              //           label: Container(
                                              //             width: 120,
                                              //             decoration: const BoxDecoration(
                                              //               color: Colors.transparent,
                                              //               borderRadius: BorderRadius.only(
                                              //                 topLeft: Radius.circular(12),
                                              //               ),
                                              //             ),
                                              //             padding:
                                              //                 const EdgeInsets.symmetric(
                                              //                     horizontal: 16),
                                              //             child: Row(
                                              //               children: [
                                              //                 Icon(Icons.person_outline,
                                              //                     size: 16,
                                              //                     color: headerTextColor),
                                              //                 const SizedBox(width: 8),
                                              //                 Text('USER ID',
                                              //                     style: TextStyle(
                                              //                         color:
                                              //                             headerTextColor,
                                              //                         fontWeight: FontWeight
                                              //                             .normal)),
                                              //               ],
                                              //             ),
                                              //           ),
                                              //         ),
                                              DataColumn(
                                                label: Container(
                                                  width: 120,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .description_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('APP ID',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  width: 150,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(Icons.title_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('TITLE',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  width: 200,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .message_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('MESSAGE',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  width: 100,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .category_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('TYPE',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  width: 100,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 12),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .mark_email_read_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('IS READ',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  width: 150,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .calendar_today_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('CREATED AT',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  width: 120,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .settings_outlined,
                                                          size: 16,
                                                          color:
                                                              headerTextColor),
                                                      const SizedBox(width: 8),
                                                      Text('ACTIONS',
                                                          style: TextStyle(
                                                              color:
                                                                  headerTextColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal)),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                            rows: dataToShow.map((item) {
                                              return DataRow(
                                                onSelectChanged: (_) {},
                                                cells: [
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: Text(
                                                          item.userId
                                                                  ?.toString() ??
                                                              '-',
                                                          style: TextStyle(
                                                            color: textColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: Text(
                                                          item.lateApplicationId
                                                                  ?.toString() ??
                                                              '-',
                                                          style: TextStyle(
                                                            color: textColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: Text(
                                                          item.title ?? '-',
                                                          style: TextStyle(
                                                            color: textColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: Text(
                                                          item.message ?? '-',
                                                          style: TextStyle(
                                                            color: textColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 4),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: isDark
                                                                ? Colors
                                                                    .blue[900]
                                                                : Colors
                                                                    .blue[100],
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4),
                                                          ),
                                                          child: Text(
                                                            item.type ?? '-',
                                                            style: TextStyle(
                                                              color: isDark
                                                                  ? Colors.white
                                                                  : Colors
                                                                      .black,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 4),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: item.isRead
                                                                            .toLowerCase() ==
                                                                        'true' ||
                                                                    item.isRead
                                                                            .toLowerCase() ==
                                                                        'read'
                                                                ? (isDark
                                                                    ? Colors.green[
                                                                        900]
                                                                    : Colors.green[
                                                                        100])
                                                                : (isDark
                                                                    ? Colors.red[
                                                                        900]
                                                                    : Colors.red[
                                                                        100]),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4),
                                                          ),
                                                          child: Text(
                                                            item.isRead.toLowerCase() ==
                                                                        'true' ||
                                                                    item.isRead
                                                                            .toLowerCase() ==
                                                                        'read'
                                                                ? 'Read'
                                                                : 'Unread',
                                                            style: TextStyle(
                                                              color: isDark
                                                                  ? Colors.white
                                                                  : Colors
                                                                      .black,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: SizedBox(
                                                        width: 150,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 16.0),
                                                          child: Row(
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(8),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: isDark
                                                                      ? Colors.blue[
                                                                          900]
                                                                      : Colors.blue[
                                                                          100],
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .calendar_today_outlined,
                                                                  size: 20,
                                                                  color: isDark
                                                                      ? Colors
                                                                          .white
                                                                      : Colors
                                                                          .black,
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                  width: 8),
                                                              Flexible(
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      _formatDate(
                                                                          item.createdAt),
                                                                      style:
                                                                          TextStyle(
                                                                        color:
                                                                            textColor,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            15,
                                                                      ),
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            5),
                                                                    Text(
                                                                      _formatTime(
                                                                          item.createdAt),
                                                                      style:
                                                                          TextStyle(
                                                                        color: isDark
                                                                            ? Colors.white70
                                                                            : Colors.black54,
                                                                        fontSize:
                                                                            13,
                                                                      ),
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    MouseRegion(
                                                      cursor: SystemMouseCursors
                                                          .click,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0),
                                                        child: SizedBox(
                                                          width: 120,
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              IconButton(
                                                                icon: Container(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          6),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                            .indigo[
                                                                        100],
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .edit_outlined,
                                                                    size: 16,
                                                                    color: Colors
                                                                            .indigo[
                                                                        600],
                                                                  ),
                                                                ),
                                                                onPressed: () =>
                                                                    Get.toNamed(
                                                                        '/admin/notifications/edit/${item.id}'),
                                                              ),
                                                              IconButton(
                                                                icon: Container(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          6),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                            .red[
                                                                        100],
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .delete_outlined,
                                                                    size: 16,
                                                                    color: Colors
                                                                            .red[
                                                                        600],
                                                                  ),
                                                                ),
                                                                onPressed: () =>
                                                                    _showDeleteDialog(
                                                                        item.id,
                                                                        controller),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF0D1C30)
                                  : Colors.white,
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                            ),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final isMobile = constraints.maxWidth <
                                    600; // Mobile breakpoint

                                return Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: Column(
                                    children: [
                                      // Pagination info (top for mobile, left for desktop)
                                      if (isMobile) ...[
                                        Obx(() => Text(
                                              controller.getPaginationText(),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: textColor,
                                                fontSize: 14,
                                              ),
                                            )),
                                        const SizedBox(height: 12),
                                      ],

                                      Row(
                                        mainAxisAlignment: isMobile
                                            ? MainAxisAlignment.center
                                            : MainAxisAlignment.spaceBetween,
                                        children: [
                                          // Show pagination info on left side for desktop
                                          if (!isMobile)
                                            Obx(() => Text(
                                                  controller
                                                      .getPaginationText(),
                                                  style: TextStyle(
                                                    color: textColor,
                                                    fontSize: 14,
                                                  ),
                                                )),

                                          // Pagination buttons
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // Previous Button
                                                Container(
                                                  constraints: BoxConstraints(
                                                    minWidth:
                                                        isMobile ? 100 : 120,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    gradient:
                                                        const LinearGradient(
                                                      colors: [
                                                        Color(0xFF0891B2),
                                                        Color(0xFF1D4ED8),
                                                      ],
                                                      begin:
                                                          Alignment.centerLeft,
                                                      end:
                                                          Alignment.centerRight,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    boxShadow: isMobile
                                                        ? []
                                                        : [
                                                            const BoxShadow(
                                                              color: Colors
                                                                  .black12,
                                                              blurRadius: 4,
                                                              offset:
                                                                  Offset(0, 2),
                                                            )
                                                          ],
                                                  ),
                                                  child: TextButton.icon(
                                                    label: Text(
                                                      'Previous',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize:
                                                            isMobile ? 13 : 14,
                                                      ),
                                                    ),
                                                    onPressed:
                                                        controller.canGoPrevious
                                                            ? controller
                                                                .previousPage
                                                            : null,
                                                    style: TextButton.styleFrom(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                        horizontal:
                                                            isMobile ? 12 : 16,
                                                        vertical:
                                                            isMobile ? 8 : 12,
                                                      ),
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      foregroundColor:
                                                          Colors.white,
                                                      disabledForegroundColor:
                                                          Colors.white
                                                              .withOpacity(0.5),
                                                    ),
                                                  ),
                                                ),

                                                SizedBox(
                                                    width: isMobile ? 6 : 8),

                                                // Next Button
                                                Container(
                                                  constraints: BoxConstraints(
                                                    minWidth:
                                                        isMobile ? 100 : 120,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    gradient:
                                                        const LinearGradient(
                                                      colors: [
                                                        Color(0xFF0891B2),
                                                        Color(0xFF1D4ED8),
                                                      ],
                                                      begin:
                                                          Alignment.centerLeft,
                                                      end:
                                                          Alignment.centerRight,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    boxShadow: isMobile
                                                        ? []
                                                        : [
                                                            const BoxShadow(
                                                              color: Colors
                                                                  .black12,
                                                              blurRadius: 4,
                                                              offset:
                                                                  Offset(0, 2),
                                                            )
                                                          ],
                                                  ),
                                                  child: TextButton.icon(
                                                    label: Text(
                                                      'Next',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize:
                                                            isMobile ? 13 : 14,
                                                      ),
                                                    ),
                                                    onPressed: controller
                                                            .canGoNext
                                                        ? controller.nextPage
                                                        : null,
                                                    style: TextButton.styleFrom(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                        horizontal:
                                                            isMobile ? 12 : 16,
                                                        vertical:
                                                            isMobile ? 8 : 12,
                                                      ),
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      foregroundColor:
                                                          Colors.white,
                                                      disabledForegroundColor:
                                                          Colors.white
                                                              .withOpacity(0.5),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   children: [
                            //     Obx(() => Text(
                            //           controller.getPaginationText(),
                            //           style: TextStyle(
                            //             color: textColor,
                            //             fontSize: 14,
                            //           ),
                            //         )),
                            //     SingleChildScrollView(
                            //       scrollDirection: Axis.horizontal,
                            //       child: Row(
                            //         mainAxisSize: MainAxisSize.min,
                            //         children: [
                            //           Container(
                            //             decoration: const BoxDecoration(
                            //               gradient: LinearGradient(
                            //                 colors: [
                            //                   Color(0xFF0891B2),
                            //                   Color(0xFF1D4ED8),
                            //                 ],
                            //                 begin: Alignment.centerLeft,
                            //                 end: Alignment.centerRight,
                            //               ),
                            //               borderRadius: BorderRadius.all(
                            //                   Radius.circular(8)),
                            //             ),
                            //             child: TextButton(
                            //               onPressed: controller.canGoPrevious
                            //                   ? controller.previousPage
                            //                   : null,
                            //               style: TextButton.styleFrom(
                            //                 padding: const EdgeInsets.symmetric(
                            //                     horizontal: 16, vertical: 12),
                            //                 shape: RoundedRectangleBorder(
                            //                   borderRadius:
                            //                       BorderRadius.circular(8),
                            //                 ),
                            //                 foregroundColor: Colors.white,
                            //                 disabledForegroundColor:
                            //                     Colors.white.withOpacity(0.6),
                            //               ),
                            //               child: const Text(
                            //                 'Previous',
                            //                 style:
                            //                     TextStyle(color: Colors.white),
                            //               ),
                            //             ),
                            //           ),
                            //           const SizedBox(width: 8),
                            //           Container(
                            //             decoration: const BoxDecoration(
                            //               gradient: LinearGradient(
                            //                 colors: [
                            //                   Color(0xFF0891B2),
                            //                   Color(0xFF1D4ED8),
                            //                 ],
                            //                 begin: Alignment.centerLeft,
                            //                 end: Alignment.centerRight,
                            //               ),
                            //               borderRadius: BorderRadius.all(
                            //                   Radius.circular(8)),
                            //             ),
                            //             child: TextButton(
                            //               onPressed: controller.canGoNext
                            //                   ? controller.nextPage
                            //                   : null,
                            //               style: TextButton.styleFrom(
                            //                 padding: const EdgeInsets.symmetric(
                            //                     horizontal: 16, vertical: 12),
                            //                 shape: RoundedRectangleBorder(
                            //                   borderRadius:
                            //                       BorderRadius.circular(8),
                            //                 ),
                            //                 foregroundColor: Colors.white,
                            //                 disabledForegroundColor:
                            //                     Colors.white.withOpacity(0.6),
                            //               ),
                            //               child: const Text(
                            //                 'Next',
                            //                 style:
                            //                     TextStyle(color: Colors.white),
                            //               ),
                            //             ),
                            //           )
                            //         ],
                            //       ),
                            //     ),
                            //   ],
                            // ),
                          ),
                        ],
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${_getMonthName(date.month)} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime? date) {
    if (date == null) return '-';
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final period = date.hour < 12 ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period';
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }
}
////-------------
///class AdminNotificationsPage extends StatelessWidget {
//   const AdminNotificationsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminNotificationController());
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final textColor = isDark ? Colors.white : Colors.black;
//     final iconColor = isDark ? Colors.white : Colors.black;
//     final hoverColor = isDark ? const Color(0xFF1E3A8A) : Colors.blue[50];

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: MediaQuery.of(context).size.width > 800 ? 80 : 20,
//                 vertical: 50,
//               ),
//               child: Column(
//                 children: [
//                   LayoutBuilder(
//                     builder: (context, constraints) {
//                       bool isMobile = constraints.maxWidth < 600;
//                       return Align(
//                         alignment: Alignment.centerLeft,
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: isDark ? const Color(0xFF0D1C30) : Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.1),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           padding: const EdgeInsets.all(24),
//                           child: LayoutBuilder(
//                             builder: (context, constraints) {
//                               bool isMobile = constraints.maxWidth < 600;
//                               if (isMobile) {
//                                 return Column(
//                                   children: [
//                                     SizedBox(
//                                       height: 48,
//                                       child: TextField(
//                                         controller: controller.searchController,
//                                         decoration: InputDecoration(
//                                           hintText: 'Search',
//                                           hintStyle: TextStyle(
//                                               color: isDark
//                                                   ? Colors.white70
//                                                   : Colors.black54),
//                                           border: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: BorderSide(
//                                               color: Colors.grey[300]!,
//                                             ),
//                                           ),
//                                           enabledBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: BorderSide(
//                                               color: Colors.grey[300]!,
//                                             ),
//                                           ),
//                                           focusedBorder: OutlineInputBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             borderSide: const BorderSide(
//                                               color: Color(0xFF0891B2),
//                                               width: 2,
//                                             ),
//                                           ),
//                                           contentPadding:
//                                               const EdgeInsets.symmetric(
//                                             horizontal: 16,
//                                             vertical: 14,
//                                           ),
//                                           prefixIcon: Icon(Icons.search,
//                                               size: 20, color: iconColor),
//                                           filled: true,
//                                           fillColor: isDark
//                                               ? Colors.grey[800]
//                                               : Colors.grey[50],
//                                         ),
//                                         style: TextStyle(color: textColor),
//                                         onChanged: (value) {
//                                           controller.searchQuery.value = value;
//                                           controller.performSearch();
//                                         },
//                                       ),
//                                     ),
//                                     const SizedBox(height: 12),
//                                     SizedBox(
//                                       height: 48,
//                                       child: InkWell(
//                                         onTap: controller.performSearch,
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             gradient: const LinearGradient(
//                                               colors: [
//                                                 Color(0xFF0891B2),
//                                                 Color(0xFF1D4ED8),
//                                               ],
//                                               begin: Alignment.centerLeft,
//                                               end: Alignment.centerRight,
//                                             ),
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Colors.black
//                                                     .withOpacity(0.1),
//                                                 blurRadius: 4,
//                                                 offset: const Offset(0, 2),
//                                               ),
//                                             ],
//                                           ),
//                                           padding: const EdgeInsets.symmetric(
//                                             horizontal: 16,
//                                             vertical: 14,
//                                           ),
//                                           child: const Center(
//                                             child: Text(
//                                               'Search',
//                                               style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontSize: 14,
//                                                 fontWeight: FontWeight.bold,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 12),
//                                     SizedBox(
//                                       height: 48,
//                                       child: InkWell(
//                                         onTap: () =>
//                                             Get.toNamed('/admin/notifications/create'),
//                                         child: Container(
//                                           padding: const EdgeInsets.symmetric(
//                                             horizontal: 16,
//                                             vertical: 14,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             gradient: const LinearGradient(
//                                               colors: [
//                                                 Color(0xFF0891B2),
//                                                 Color(0xFF1D4ED8),
//                                               ],
//                                               begin: Alignment.centerLeft,
//                                               end: Alignment.centerRight,
//                                             ),
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Colors.black
//                                                     .withOpacity(0.1),
//                                                 blurRadius: 4,
//                                                 offset: const Offset(0, 2),
//                                               ),
//                                             ],
//                                           ),
//                                           child: const Center(
//                                             child: Row(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 Icon(Icons.add,
//                                                     size: 20,
//                                                     color: Colors.white),
//                                                 SizedBox(width: 8),
//                                                 Text(
//                                                   'Create New',
//                                                   style: TextStyle(
//                                                     color: Colors.white,
//                                                     fontSize: 14,
//                                                     fontWeight: FontWeight.bold,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               } else {
//                                 return Row(
//                                   children: [
//                                     Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         SizedBox(
//                                           width: constraints.maxWidth > 1200
//                                               ? 280
//                                               : 250,
//                                           height: 52,
//                                           child: TextField(
//                                             controller:
//                                                 controller.searchController,
//                                             decoration: InputDecoration(
//                                               hintText: 'Search',
//                                               hintStyle: TextStyle(
//                                                   color: isDark
//                                                       ? Colors.white70
//                                                       : Colors.black54),
//                                               border: OutlineInputBorder(
//                                                 borderRadius:
//                                                     BorderRadius.circular(12),
//                                                 borderSide: BorderSide(
//                                                   color: Colors.grey[300]!,
//                                                 ),
//                                               ),
//                                               enabledBorder: OutlineInputBorder(
//                                                 borderRadius:
//                                                     BorderRadius.circular(12),
//                                                 borderSide: BorderSide(
//                                                   color: Colors.grey[300]!,
//                                                 ),
//                                               ),
//                                               focusedBorder: OutlineInputBorder(
//                                                 borderRadius:
//                                                     BorderRadius.circular(12),
//                                                 borderSide: const BorderSide(
//                                                   color: Color(0xFF0891B2),
//                                                   width: 2,
//                                                 ),
//                                               ),
//                                               contentPadding:
//                                                   const EdgeInsets.symmetric(
//                                                 horizontal: 16,
//                                                 vertical: 16,
//                                               ),
//                                               prefixIcon: Icon(Icons.search,
//                                                   size: 20, color: iconColor),
//                                               filled: true,
//                                               fillColor: isDark
//                                                   ? const Color(0xFF1F2937)
//                                                   : Colors.grey[50],
//                                             ),
//                                             style: TextStyle(color: textColor),
//                                             onChanged: (value) {
//                                               controller.searchQuery.value =
//                                                   value;
//                                               controller.performSearch();
//                                             },
//                                           ),
//                                         ),
//                                         const SizedBox(width: 12),
//                                         SizedBox(
//                                           height: 52,
//                                           width: 100,
//                                           child: InkWell(
//                                             onTap: controller.performSearch,
//                                             child: Container(
//                                               decoration: BoxDecoration(
//                                                 gradient: const LinearGradient(
//                                                   colors: [
//                                                     Color(0xFF0891B2),
//                                                     Color(0xFF1D4ED8),
//                                                   ],
//                                                   begin: Alignment.centerLeft,
//                                                   end: Alignment.centerRight,
//                                                 ),
//                                                 borderRadius:
//                                                     BorderRadius.circular(12),
//                                                 boxShadow: [
//                                                   BoxShadow(
//                                                     color: Colors.black
//                                                         .withOpacity(0.1),
//                                                     blurRadius: 4,
//                                                     offset: const Offset(0, 2),
//                                                   ),
//                                                 ],
//                                               ),
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                 horizontal: 16,
//                                                 vertical: 14,
//                                               ),
//                                               child: const Center(
//                                                 child: Text(
//                                                   'Search',
//                                                   style: TextStyle(
//                                                     color: Colors.white,
//                                                     fontSize: 14,
//                                                     fontWeight: FontWeight.bold,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const Expanded(child: SizedBox()),
//                                     SizedBox(
//                                       height: 52,
//                                       child: InkWell(
//                                         onTap: () =>
//                                             Get.toNamed('/admin/notifications/create'),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             gradient: const LinearGradient(
//                                               colors: [
//                                                 Color(0xFF0891B2),
//                                                 Color(0xFF1D4ED8),
//                                               ],
//                                               begin: Alignment.centerLeft,
//                                               end: Alignment.centerRight,
//                                             ),
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Colors.black
//                                                     .withOpacity(0.1),
//                                                 blurRadius: 4,
//                                                 offset: const Offset(0, 2),
//                                               ),
//                                             ],
//                                           ),
//                                           padding: const EdgeInsets.symmetric(
//                                             horizontal: 24,
//                                             vertical: 14,
//                                           ),
//                                           child: const Center(
//                                             child: Row(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 Icon(Icons.add,
//                                                     size: 20,
//                                                     color: Colors.white),
//                                                 SizedBox(width: 8),
//                                                 Text(
//                                                   'Create New',
//                                                   style: TextStyle(
//                                                     color: Colors.white,
//                                                     fontSize: 14,
//                                                     fontWeight: FontWeight.bold,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               }
//                             },
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   Obx(() => controller.isSearching.value
//                       ? Container(
//                           padding: const EdgeInsets.all(12),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             color: isDark ? const Color(0xFF0D1C30) : Colors.white,
//                             borderRadius: BorderRadius.circular(8),
//                             border: Border.all(color: Colors.blue[200]!),
//                           ),
//                           child: Row(
//                             children: [
//                               Icon(Icons.info_outline,
//                                   color: Colors.blue[600], size: 20),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: Text(
//                                   'Showing search results for "${controller.searchQuery.value}"',
//                                   style: TextStyle(
//                                     color: isDark ? Colors.white : Colors.black,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: controller.clearSearch,
//                                 child: Text('Clear',
//                                     style: TextStyle(
//                                         color: isDark
//                                             ? Colors.white
//                                             : Colors.black)),
//                               ),
//                             ],
//                           ),
//                         )
//                       : const SizedBox.shrink()),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: isDark ? const Color(0xFF0D1C30) : Colors.white,
//                       borderRadius: const BorderRadius.only(
//                         topLeft: Radius.circular(12),
//                         topRight: Radius.circular(12),
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 4,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Obx(() {
//                       if (controller.isLoading.value) {
//                         return const SizedBox(
//                           height: 400,
//                           child: Center(child: CircularProgressIndicator()),
//                         );
//                       }

//                       final dataToShow = controller.filteredNotifications;

//                       if (dataToShow.isEmpty) {
//                         return SizedBox(
//                           height: 400,
//                           child: Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   controller.isSearching.value
//                                       ? Icons.search_off
//                                       : Icons.assignment_outlined,
//                                   size: 64,
//                                   color: isDark
//                                       ? Colors.grey[400]
//                                       : Colors.grey[600],
//                                 ),
//                                 const SizedBox(height: 16),
//                                 Text(
//                                   controller.isSearching.value
//                                       ? 'No notifications found for "${controller.searchQuery.value}"'
//                                       : 'No notifications available',
//                                   style: TextStyle(
//                                     color: isDark ? Colors.white : Colors.black,
//                                     fontSize: 16,
//                                   ),
//                                 ),
//                                 if (controller.isSearching.value) ...[
//                                   const SizedBox(height: 16),
//                                   TextButton(
//                                     onPressed: controller.clearSearch,
//                                     child: Text('Clear Search',
//                                         style: TextStyle(
//                                             color: isDark
//                                                 ? Colors.white
//                                                 : Colors.black)),
//                                   ),
//                                 ],
//                               ],
//                             ),
//                           ),
//                         );
//                       }

//                       return Column(
//                         children: [
//                           LayoutBuilder(
//                             builder: (context, constraints) {
//                               final screenWidth = constraints.maxWidth;
//                               final availableWidth = screenWidth - 120;

//                               return Container(
//                                 width: double.infinity,
//                                 child: SingleChildScrollView(
//                                   scrollDirection: Axis.horizontal,
//                                   child: ConstrainedBox(
//                                     constraints: BoxConstraints(
//                                       minWidth: screenWidth,
//                                     ),
//                                     child: Theme(
//                                       data: Theme.of(context).copyWith(
//                                         dataTableTheme: DataTableThemeData(
//                                           headingRowColor:
//                                               MaterialStateProperty.all(
//                                             isDark
//                                                 ? const Color(0xFF374151)
//                                                 : Colors.grey[200]!,
//                                           ),
//                                           headingTextStyle: TextStyle(
//                                             color: isDark
//                                                 ? Colors.white
//                                                 : Colors.black,
//                                             fontWeight: FontWeight.w600,
//                                             fontSize: 13,
//                                           ),
//                                           dataRowColor: MaterialStateProperty
//                                               .resolveWith<Color?>(
//                                             (Set<MaterialState> states) {
//                                               if (states.contains(
//                                                   MaterialState.hovered)) {
//                                                 return hoverColor;
//                                               }
//                                               return isDark
//                                                   ? const Color(0xFF0D1C30)
//                                                   : Colors.white;
//                                             },
//                                           ),
//                                           dataTextStyle: TextStyle(
//                                             color: textColor,
//                                           ),
//                                         ),
//                                       ),
//                                       child: Theme(
//                                         data: Theme.of(context).copyWith(
//                                           dataTableTheme:
//                                               const DataTableThemeData(
//                                             dataRowMinHeight: 64,
//                                             dataRowMaxHeight: 72,
//                                           ),
//                                         ),
//                                         child: DataTable(
//                                           showCheckboxColumn: false,
//                                           columnSpacing: 0,
//                                           horizontalMargin: 0,
//                                           columns: [
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 120,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.person_outline,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('USER ID',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 120,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.assignment_outlined,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('LATE APP ID',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 200,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.title_outlined,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('TITLE',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 250,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.message_outlined,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('MESSAGE',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 120,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.category_outlined,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('TYPE',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 100,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.check_circle_outline,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('READ',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 150,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.calendar_today_outlined,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('CREATED AT',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 100,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: Row(
//                                                   children: [
//                                                     Icon(Icons.settings_outlined,
//                                                         size: 16,
//                                                         color: iconColor),
//                                                     const SizedBox(width: 8),
//                                                     Text('ACTIONS',
//                                                         style: TextStyle(
//                                                             color: textColor)),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                           rows: dataToShow.map((item) {
//                                             return DataRow(
//                                               onSelectChanged: (_) {}, // Enables hover
//                                               cells: [
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Text(
//                                                         item.userId?.toString() ?? '-',
//                                                         style: TextStyle(
//                                                           color: textColor,
//                                                           fontWeight: FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Text(
//                                                         item.lateApplicationId?.toString() ?? '-',
//                                                         style: TextStyle(
//                                                           color: textColor,
//                                                           fontWeight: FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Text(
//                                                         item.title ?? '-',
//                                                         style: TextStyle(
//                                                           color: textColor,
//                                                           fontWeight: FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Text(
//                                                         item.message ?? '-',
//                                                         style: TextStyle(
//                                                           color: textColor,
//                                                           fontWeight: FontWeight.w500,
//                                                         ),
//                                                         overflow: TextOverflow.ellipsis,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Text(
//                                                         item.type ?? '-',
//                                                         style: TextStyle(
//                                                           color: textColor,
//                                                           fontWeight: FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Row(
//                                                         children: [
//                                                           Container(
//                                                             padding: const EdgeInsets.all(5),
//                                                             decoration: BoxDecoration(
//                                                               color: item.isRead
//                                                                   ? Colors.green[100]
//                                                                   : Colors.red[100],
//                                                               borderRadius: BorderRadius.circular(12),
//                                                             ),
//                                                             child: Icon(
//                                                               item.isRead ? Icons.check : Icons.close,
//                                                               size: 15,
//                                                               color: item.isRead
//                                                                   ? Colors.green[600]
//                                                                   : Colors.red[600],
//                                                             ),
//                                                           ),
//                                                           const SizedBox(width: 8),
//                                                           Text(
//                                                             item.isRead ? 'Yes' : 'No',
//                                                             style: TextStyle(
//                                                               color: textColor,
//                                                               fontWeight: FontWeight.w500,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: Row(
//                                                         children: [
//                                                           Container(
//                                                             padding: const EdgeInsets.all(8),
//                                                             decoration: BoxDecoration(
//                                                               color: isDark
//                                                                   ? Colors.blue[900]
//                                                                   : Colors.blue[100],
//                                                               borderRadius: BorderRadius.circular(8),
//                                                             ),
//                                                             child: Icon(
//                                                               Icons.calendar_today_outlined,
//                                                               size: 20,
//                                                               color: isDark
//                                                                   ? Colors.white
//                                                                   : Colors.black,
//                                                             ),
//                                                           ),
//                                                           const SizedBox(width: 8),
//                                                           Flexible(
//                                                             child: Column(
//                                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                                               mainAxisSize: MainAxisSize.min,
//                                                               children: [
//                                                                 Text(
//                                                                   _formatDate(item.createdAt),
//                                                                   style: TextStyle(
//                                                                     color: textColor,
//                                                                     fontWeight: FontWeight.w500,
//                                                                     fontSize: 15,
//                                                                   ),
//                                                                   overflow: TextOverflow.ellipsis,
//                                                                 ),
//                                                                 const SizedBox(height: 5),
//                                                                 Text(
//                                                                   _formatTime(item.createdAt),
//                                                                   style: TextStyle(
//                                                                     color: isDark
//                                                                         ? Colors.white70
//                                                                         : Colors.black54,
//                                                                     fontSize: 13,
//                                                                   ),
//                                                                   overflow: TextOverflow.ellipsis,
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   MouseRegion(
//                                                     cursor: SystemMouseCursors.click,
//                                                     child: Padding(
//                                                       padding: const EdgeInsets.only(left: 16.0),
//                                                       child: SizedBox(
//                                                         width: 100,
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.min,
//                                                           children: [
//                                                             IconButton(
//                                                               icon: Container(
//                                                                 padding: const EdgeInsets.all(6),
//                                                                 decoration: BoxDecoration(
//                                                                   color: Colors.indigo[100],
//                                                                   shape: BoxShape.circle,
//                                                                 ),
//                                                                 child: Icon(
//                                                                   Icons.edit_outlined,
//                                                                   size: 16,
//                                                                   color: Colors.indigo[600],
//                                                                 ),
//                                                               ),
//                                                               onPressed: () => Get.toNamed(
//                                                                   '/admin/notifications/edit/${item.id}'),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             );
//                                           }).toList(),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                           Divider(
//                             thickness: 1,
//                             color: isDark ? Colors.white : Colors.black,
//                           ),
//                           Container(
//                             padding: const EdgeInsets.all(16),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Obx(() => Text(
//                                       controller.getPaginationText(),
//                                       style: TextStyle(
//                                         color: textColor,
//                                         fontSize: 14,
//                                       ),
//                                     )),
//                                 Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Container(
//                                       decoration: const BoxDecoration(
//                                         gradient: LinearGradient(
//                                           colors: [
//                                             Color(0xFF0891B2),
//                                             Color(0xFF1D4ED8),
//                                           ],
//                                           begin: Alignment.centerLeft,
//                                           end: Alignment.centerRight,
//                                         ),
//                                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                                       ),
//                                       child: TextButton(
//                                         onPressed: controller.canGoPrevious
//                                             ? controller.previousPage
//                                             : null,
//                                         style: TextButton.styleFrom(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 16, vertical: 12),
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(8),
//                                           ),
//                                           foregroundColor: Colors.white,
//                                           disabledForegroundColor: Colors.white.withOpacity(0.6),
//                                         ),
//                                         child: const Text(
//                                           'Previous',
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Container(
//                                       decoration: const BoxDecoration(
//                                         gradient: LinearGradient(
//                                           colors: [
//                                             Color(0xFF0891B2),
//                                             Color(0xFF1D4ED8),
//                                           ],
//                                           begin: Alignment.centerLeft,
//                                           end: Alignment.centerRight,
//                                         ),
//                                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                                       ),
//                                       child: TextButton(
//                                         onPressed: controller.canGoNext
//                                             ? controller.nextPage
//                                             : null,
//                                         style: TextButton.styleFrom(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 16, vertical: 12),
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(8),
//                                           ),
//                                           foregroundColor: Colors.white,
//                                           disabledForegroundColor: Colors.white.withOpacity(0.6),
//                                         ),
//                                         child: const Text(
//                                           'Next',
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       );
//                     }),
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _formatDate(DateTime? date) {
//     if (date == null) return '';
//     return '${_getMonthName(date.month)} ${date.day}, ${date.year}';
//   }

//   String _formatTime(DateTime? date) {
//     if (date == null) return '';
//     final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
//     final period = date.hour < 12 ? 'AM' : 'PM';
//     return '${hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period';
//   }

//   String _getMonthName(int month) {
//     const months = [
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec'
//     ];
//     return months[month - 1];
//   }
// }
