import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/user/presentation/bloc/admin_user_controller.dart';

class AdminUsersPage extends StatelessWidget {
  const AdminUsersPage({super.key});

  void _showDeleteDialog(String id, AdminUserController controller) {
    Get.dialog(
      AlertDialog(
        title:
            const Text('Confirm Delete', style: TextStyle(color: Colors.black)),
        content: const Text('Are you sure you want to delete this user?',
            style: TextStyle(color: Colors.black)),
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
    final controller = Get.put(AdminUserController());
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final iconColor = isDark ? Colors.white : Colors.black;
    final hoverColor = isDark ? const Color(0xFF1E3A8A) : Colors.blue[50];

    return AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width > 800 ? 20 : 20,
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
                          // decoration: BoxDecoration(
                          //   color:
                          //       isDark ? const Color(0xFF0D1C30) : Colors.white,
                          //   borderRadius: BorderRadius.circular(12),
                          //   boxShadow: [
                          //     BoxShadow(
                          //       color: Colors.black.withOpacity(0.1),
                          //       blurRadius: 4,
                          //       offset: const Offset(0, 2),
                          //     ),
                          //   ],
                          // ),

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
                                        onTap: () =>
                                            Get.toNamed('/admin/users/create'),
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
                                                  'Add New',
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
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          width: constraints.maxWidth > 1200
                                              ? 280
                                              : 250,
                                          height: 40,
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
                                          height: 40,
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
                                                vertical: 10,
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
                                      height: 40,
                                      child: InkWell(
                                        onTap: () =>
                                            Get.toNamed('/admin/users/create'),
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
                                            vertical: 10,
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
                                                  'Add New',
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
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12), // Add this line
                        bottomRight: Radius.circular(12), // Add this line
                      ),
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

                      final dataToShow = controller.filteredUsers;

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
                                      : Icons.assignment_outlined,
                                  size: 64,
                                  color: isDark
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  controller.isSearching.value
                                      ? 'No users found for "${controller.searchQuery.value}"'
                                      : 'No users available',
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
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final screenWidth = constraints.maxWidth;
                              final availableWidth = screenWidth - 120;

                              return Container(
                                width: double.infinity,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minWidth: screenWidth,
                                    ),
                                    child: Theme(
                                      data: Theme.of(context).copyWith(
                                        dataTableTheme: DataTableThemeData(
                                          headingRowColor:
                                              MaterialStateProperty.all(
                                            isDark
                                                ? const Color(0xFF374151)
                                                : Colors.grey[200]!,
                                          ),
                                          headingTextStyle: const TextStyle(
                                            color: Colors
                                                .white, // Force white text here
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
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(12),
                                          topRight: Radius.circular(12),
                                        ),
                                        child: Theme(
                                          data: Theme.of(context).copyWith(
                                            dataTableTheme: DataTableThemeData(
                                              headingRowColor:
                                                  MaterialStateProperty
                                                      .resolveWith<Color?>(
                                                (Set<MaterialState> states) {
                                                  return isDark
                                                      ? const Color(
                                                          0xFF374151) // Dark mode header color
                                                      : const Color(
                                                          0xFF1D4ED8); // Light mode header color
                                                },
                                              ),
                                              headingTextStyle: TextStyle(
                                                color: Colors
                                                    .white, // Header text color (white in both modes)
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13,
                                              ),
                                              dataRowColor:
                                                  MaterialStateProperty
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
                                          child: DataTable(
                                            showCheckboxColumn: false,
                                            columnSpacing: 0,
                                            horizontalMargin: 0,
                                            columns: [
                                              DataColumn(
                                                label: Container(
                                                  width: 200,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  child: Row(
                                                    children: [
                                                      Icon(Icons.person_outline,
                                                          size: 16,
                                                          color: Colors.white),
                                                      const SizedBox(width: 8),
                                                      Text('USER',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          )),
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
                                                      Icon(Icons.email_outlined,
                                                          size: 16,
                                                          color: Colors.white),
                                                      const SizedBox(width: 8),
                                                      Text('EMAIL',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          )),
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
                                                              .admin_panel_settings_outlined,
                                                          size: 16,
                                                          color: Colors.white),
                                                      const SizedBox(width: 8),
                                                      Text('ROLE',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          )),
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
                                                            .toggle_on_outlined,
                                                        size: 16,
                                                        color: Colors.white,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text(
                                                        'STATUS',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontWeight: FontWeight
                                                              .normal, // 👈 explicitly set to normal
                                                        ),
                                                      ),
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
                                                          color: Colors.white),
                                                      const SizedBox(width: 8),
                                                      Text('CREATED AT',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          )),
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
                                                  child: const Row(
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .settings_outlined,
                                                          size: 16,
                                                          color: Colors.white),
                                                      SizedBox(width: 8),
                                                      Text('ACTIONS',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          )),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                            rows: dataToShow.map((item) {
                                              return DataRow(
                                                onSelectChanged:
                                                    (_) {}, // Enables hover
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
                                                        child: Row(
                                                          children: [
                                                            Container(
                                                              width: 32,
                                                              height: 32,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                image: item.image !=
                                                                        null
                                                                    ? DecorationImage(
                                                                        image: NetworkImage(
                                                                            item.image!),
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      )
                                                                    : const DecorationImage(
                                                                        image: NetworkImage(
                                                                            'https://images.pexels.com/photos/771742/pexels-photo-771742.jpeg'),
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 8),
                                                            Text(
                                                              item.name,
                                                              style: TextStyle(
                                                                color: isDark
                                                                    ? Colors
                                                                        .white
                                                                    : Colors
                                                                        .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ],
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
                                                          item.email,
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
                                                                      .all(5),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .green[100],
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                              child: Icon(
                                                                Icons
                                                                    .admin_panel_settings_outlined,
                                                                size: 15,
                                                                color: Colors
                                                                    .green[600],
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 8),
                                                            Text(
                                                              item.role,
                                                              style: TextStyle(
                                                                color:
                                                                    textColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ],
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
                                                        child: Row(
                                                          children: [
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(5),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: item
                                                                        .isActive
                                                                    ? Colors.green[
                                                                        100]
                                                                    : Colors.red[
                                                                        100],
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                              child: Icon(
                                                                item.isActive
                                                                    ? Icons
                                                                        .check
                                                                    : Icons
                                                                        .close,
                                                                size: 15,
                                                                color: item
                                                                        .isActive
                                                                    ? Colors.green[
                                                                        600]
                                                                    : Colors.red[
                                                                        600],
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 8),
                                                            Text(
                                                              item.isActive
                                                                  ? 'Active'
                                                                  : 'Inactive',
                                                              style: TextStyle(
                                                                color:
                                                                    textColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ],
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
                                                                          FontWeight
                                                                              .w500,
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
                                                                          ? Colors
                                                                              .white70
                                                                          : Colors
                                                                              .black54,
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
                                                                        '/admin/users/edit/${item.id}'),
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
                              );
                            },
                          ),
                          Divider(
                            thickness: 1,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                          Container(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(child: Obx(() => Text(
                                      controller.getPaginationText(),
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 14,
                                      ),
                                    ))),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF0891B2),
                                            Color(0xFF1D4ED8),
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: TextButton(
                                        onPressed: controller.canGoPrevious
                                            ? controller.previousPage
                                            : null,
                                        style: TextButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 12),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          foregroundColor: Colors.white,
                                          disabledForegroundColor:
                                              Colors.white.withOpacity(0.6),
                                        ),
                                        child: const Text(
                                          'Previous',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF0891B2),
                                            Color(0xFF1D4ED8),
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                      child: TextButton(
                                        onPressed: controller.canGoNext
                                            ? controller.nextPage
                                            : null,
                                        style: TextButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 12),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          foregroundColor: Colors.white,
                                          disabledForegroundColor:
                                              Colors.white.withOpacity(0.6),
                                        ),
                                        child: const Text(
                                          'Next',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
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
    if (date == null) return '';
    return '${_getMonthName(date.month)} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime? date) {
    if (date == null) return '';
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
// class AdminUsersPage extends StatelessWidget {
//   const AdminUsersPage({super.key});

//   void _showDeleteDialog(String id, AdminUserController controller) {
//     Get.dialog(
//       AlertDialog(
//         title: const Text('Confirm Delete'),
//         content: const Text('Are you sure you want to delete this user?'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Get.back();
//               controller.delete(id);
//             },
//             child: const Text('Delete', style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminUserController());
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: MediaQuery.of(context).size.width > 800 ? 100 : 20,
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
//                             color: isDark ? Colors.grey[900] : Colors.white,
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
//                                           prefixIcon: const Icon(Icons.search,
//                                               size: 20),
//                                           filled: true,
//                                           fillColor: isDark
//                                               ? Colors.grey[800]
//                                               : Colors.grey[50],
//                                         ),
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
//                                             Get.toNamed('/admin/users/create'),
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
//                                             child: Row(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 Icon(Icons.add,
//                                                     size: 20,
//                                                     color: Colors.white),
//                                                 SizedBox(width: 8),
//                                                 Text(
//                                                   'Add New',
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
//                                               ? 550
//                                               : 300,
//                                           height: 52,
//                                           child: TextField(
//                                             controller:
//                                                 controller.searchController,
//                                             decoration: InputDecoration(
//                                               hintText: 'Search',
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
//                                               prefixIcon: const Icon(
//                                                   Icons.search,
//                                                   size: 20),
//                                               filled: true,
//                                               fillColor: isDark
//                                                   ? Colors.grey[800]
//                                                   : Colors.grey[50],
//                                             ),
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
//                                                 horizontal: 24,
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
//                                             Get.toNamed('/admin/users/create'),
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
//                                                   'Add New',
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
//                             color: Colors.blue[50],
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
//                                     color: Colors.blue[700],
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: controller.clearSearch,
//                                 child: const Text('Clear'),
//                               ),
//                             ],
//                           ),
//                         )
//                       : const SizedBox.shrink()),
//                   // Main Table Container
//                   Container(
//                     decoration: BoxDecoration(
//                       color: isDark ? const Color(0xFF1F2937) : Colors.white,
//                       borderRadius: BorderRadius.circular(12),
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

//                       final dataToShow = controller.filteredUsers;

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
//                                   color: Colors.grey[400],
//                                 ),
//                                 const SizedBox(height: 16),
//                                 Text(
//                                   controller.isSearching.value
//                                       ? 'No users found for "${controller.searchQuery.value}"'
//                                       : 'No users available',
//                                   style: TextStyle(
//                                     color: Colors.grey[600],
//                                     fontSize: 16,
//                                   ),
//                                 ),
//                                 if (controller.isSearching.value) ...[
//                                   const SizedBox(height: 16),
//                                   TextButton(
//                                     onPressed: controller.clearSearch,
//                                     child: const Text('Clear Search'),
//                                   ),
//                                 ],
//                               ],
//                             ),
//                           ),
//                         );
//                       }

//                       return Column(
//                         children: [
//                           // Table Container with proper width handling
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
//                                             const Color(0xFF374151),
//                                           ),
//                                           dataRowColor: MaterialStateProperty
//                                               .resolveWith<Color?>(
//                                             (Set<MaterialState> states) {
//                                               if (states.contains(
//                                                   MaterialState.hovered)) {
//                                                 return isDark
//                                                     ? Colors.grey[800]
//                                                     : Colors.grey[50];
//                                               }
//                                               return isDark
//                                                   ? const Color(0xFF1F2937)
//                                                   : Colors.white;
//                                             },
//                                           ),
//                                         ),
//                                       ),
//                                       child: DataTable(
//                                         columnSpacing: 0,
//                                         horizontalMargin: 0,
//                                         headingTextStyle: const TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 13,
//                                         ),
//                                         columns: [
//                                           DataColumn(
//                                             label: Container(
//                                               width: 150,
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 16),
//                                               child: const Row(
//                                                 children: [
//                                                   Icon(Icons.person_outline,
//                                                       size: 16,
//                                                       color: Colors.white),
//                                                   SizedBox(width: 8),
//                                                   Text('USER'),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           DataColumn(
//                                             label: Container(
//                                               width: 200,
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 16),
//                                               child: const Row(
//                                                 children: [
//                                                   Icon(Icons.email_outlined,
//                                                       size: 16,
//                                                       color: Colors.white),
//                                                   SizedBox(width: 8),
//                                                   Text('EMAIL'),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           DataColumn(
//                                             label: Container(
//                                               width: 120,
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 16),
//                                               child: const Row(
//                                                 children: [
//                                                   Icon(
//                                                       Icons
//                                                           .admin_panel_settings_outlined,
//                                                       size: 16,
//                                                       color: Colors.white),
//                                                   SizedBox(width: 8),
//                                                   Text('ROLE'),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           DataColumn(
//                                             label: Container(
//                                               width: 120,
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 16),
//                                               child: const Row(
//                                                 children: [
//                                                   Icon(Icons.toggle_on_outlined,
//                                                       size: 16,
//                                                       color: Colors.white),
//                                                   SizedBox(width: 8),
//                                                   Text('STATUS'),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           DataColumn(
//                                             label: Container(
//                                               width: 150,
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 16),
//                                               child: const Row(
//                                                 children: [
//                                                   Icon(
//                                                       Icons
//                                                           .calendar_today_outlined,
//                                                       size: 16,
//                                                       color: Colors.white),
//                                                   SizedBox(width: 8),
//                                                   Text('CREATED AT'),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           DataColumn(
//                                             label: Container(
//                                               width: 120,
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 16),
//                                               child: const Row(
//                                                 children: [
//                                                   Icon(Icons.settings_outlined,
//                                                       size: 16,
//                                                       color: Colors.white),
//                                                   SizedBox(width: 8),
//                                                   Text('ACTIONS'),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                         rows: dataToShow.map((item) {
//                                           return DataRow(
//                                             cells: [
//                                               // DataCell(
//                                               //   Container(
//                                               //     width: 150,
//                                               //     padding: const EdgeInsets
//                                               //         .symmetric(
//                                               //         horizontal: 16),
//                                               //     child: Text(
//                                               //       item.name,
//                                               //       style: TextStyle(
//                                               //         color: isDark
//                                               //             ? Colors.white
//                                               //             : Colors.blue[800],
//                                               //         fontWeight:
//                                               //             FontWeight.w500,
//                                               //       ),
//                                               //       overflow:
//                                               //           TextOverflow.ellipsis,
//                                               //     ),
//                                               //   ),
//                                               // ),
//                                               DataCell(
//                                                 Container(
//                                                   width: 150,
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       horizontal: 16),
//                                                   child: Row(
//                                                     children: [
//                                                       // User image/avatar
//                                                       Container(
//                                                         width: 32,
//                                                         height: 32,
//                                                         decoration:
//                                                             BoxDecoration(
//                                                           shape:
//                                                               BoxShape.circle,
//                                                           image: item.image !=
//                                                                   null
//                                                               ? DecorationImage(
//                                                                   image: NetworkImage(
//                                                                       item.image!),
//                                                                   fit: BoxFit
//                                                                       .cover,
//                                                                 )
//                                                               : const DecorationImage(
//                                                                   image: NetworkImage(
//                                                                       'https://images.pexels.com/photos/771742/pexels-photo-771742.jpeg'),
//                                                                   fit: BoxFit
//                                                                       .cover,
//                                                                 ),
//                                                         ),
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       // User name
//                                                       Expanded(
//                                                         child: Text(
//                                                           item.name,
//                                                           style: TextStyle(
//                                                             color: isDark
//                                                                 ? Colors.white
//                                                                 : Colors
//                                                                     .blue[800],
//                                                             fontWeight:
//                                                                 FontWeight.w500,
//                                                           ),
//                                                           overflow: TextOverflow
//                                                               .ellipsis,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               DataCell(
//                                                 Container(
//                                                   width: 200,
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       horizontal: 16),
//                                                   child: Text(
//                                                     item.email,
//                                                     style: TextStyle(
//                                                       color: isDark
//                                                           ? Colors.white
//                                                           : Colors.grey[800],
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                     ),
//                                                     overflow:
//                                                         TextOverflow.ellipsis,
//                                                   ),
//                                                 ),
//                                               ),
//                                               DataCell(
//                                                 Container(
//                                                   width: 120,
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       horizontal: 16),
//                                                   child: Row(
//                                                     children: [
//                                                       Container(
//                                                         padding:
//                                                             const EdgeInsets
//                                                                 .all(5),
//                                                         decoration:
//                                                             BoxDecoration(
//                                                           color:
//                                                               Colors.green[100],
//                                                           borderRadius:
//                                                               BorderRadius
//                                                                   .circular(12),
//                                                         ),
//                                                         child: Icon(
//                                                           Icons
//                                                               .admin_panel_settings_outlined,
//                                                           size: 15,
//                                                           color:
//                                                               Colors.green[600],
//                                                         ),
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       Text(
//                                                         item.role,
//                                                         style: TextStyle(
//                                                           color: isDark
//                                                               ? Colors.white
//                                                               : Colors
//                                                                   .grey[800],
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               DataCell(
//                                                 Container(
//                                                   width: 120,
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       horizontal: 16),
//                                                   child: Row(
//                                                     children: [
//                                                       Container(
//                                                         padding:
//                                                             const EdgeInsets
//                                                                 .all(5),
//                                                         decoration:
//                                                             BoxDecoration(
//                                                           color: item.isActive
//                                                               ? Colors
//                                                                   .green[100]
//                                                               : Colors.red[100],
//                                                           borderRadius:
//                                                               BorderRadius
//                                                                   .circular(12),
//                                                         ),
//                                                         child: Icon(
//                                                           item.isActive
//                                                               ? Icons.check
//                                                               : Icons.close,
//                                                           size: 15,
//                                                           color: item.isActive
//                                                               ? Colors
//                                                                   .green[600]
//                                                               : Colors.red[600],
//                                                         ),
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       Text(
//                                                         item.isActive
//                                                             ? 'Active'
//                                                             : 'Inactive',
//                                                         style: TextStyle(
//                                                           color: isDark
//                                                               ? Colors.white
//                                                               : Colors
//                                                                   .grey[800],
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               DataCell(
//                                                 Container(
//                                                   width: 150,
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       horizontal: 16),
//                                                   child: Row(
//                                                     children: [
//                                                       Container(
//                                                         padding: const EdgeInsets
//                                                             .all(
//                                                             8), // Equivalent to p-2
//                                                         decoration:
//                                                             BoxDecoration(
//                                                           color: isDark
//                                                               ? Colors.blue[900]
//                                                               : Colors.blue[
//                                                                   100], // dark:bg-blue-900 / bg-blue-100
//                                                           borderRadius:
//                                                               BorderRadius.circular(
//                                                                   8), // rounded-lg
//                                                         ),
//                                                         child: const Icon(
//                                                           Icons
//                                                               .calendar_today_outlined,
//                                                           size: 20,
//                                                           color: Colors.white,
//                                                         ),
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         mainAxisSize:
//                                                             MainAxisSize.min,
//                                                         children: [
//                                                           Text(
//                                                             _formatDate(
//                                                                 item.createdAt),
//                                                             style: TextStyle(
//                                                               color: isDark
//                                                                   ? Colors.white
//                                                                   : Colors.grey[
//                                                                       800],
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w500,
//                                                               fontSize: 12,
//                                                             ),
//                                                           ),
//                                                           Text(
//                                                             _formatTime(
//                                                                 item.createdAt),
//                                                             style: TextStyle(
//                                                               color: isDark
//                                                                   ? Colors
//                                                                       .white70
//                                                                   : Colors.grey[
//                                                                       600],
//                                                               fontSize: 11,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               DataCell(
//                                                 Container(
//                                                   width: 120,
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       horizontal: 16),
//                                                   child: Row(
//                                                     mainAxisSize:
//                                                         MainAxisSize.min,
//                                                     children: [
//                                                       IconButton(
//                                                         icon: Container(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .all(6),
//                                                           decoration:
//                                                               BoxDecoration(
//                                                             color: Colors
//                                                                 .indigo[100],
//                                                             shape:
//                                                                 BoxShape.circle,
//                                                           ),
//                                                           child: Icon(
//                                                             Icons.edit_outlined,
//                                                             size: 16,
//                                                             color: Colors
//                                                                 .indigo[600],
//                                                           ),
//                                                         ),
//                                                         onPressed: () =>
//                                                             Get.toNamed(
//                                                                 '/admin/users/edit/${item.id}'),
//                                                       ),
//                                                       IconButton(
//                                                         icon: Container(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .all(6),
//                                                           decoration:
//                                                               BoxDecoration(
//                                                             color:
//                                                                 Colors.red[100],
//                                                             shape:
//                                                                 BoxShape.circle,
//                                                           ),
//                                                           child: Icon(
//                                                             Icons
//                                                                 .delete_outlined,
//                                                             size: 16,
//                                                             color:
//                                                                 Colors.red[600],
//                                                           ),
//                                                         ),
//                                                         onPressed: () =>
//                                                             _showDeleteDialog(
//                                                                 item.id,
//                                                                 controller),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           );
//                                         }).toList(),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                           // Footer with pagination
//                           Container(
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: isDark
//                                   ? const Color(0xFF374151)
//                                   : Colors.grey[50],
//                               borderRadius: const BorderRadius.only(
//                                 bottomLeft: Radius.circular(12),
//                                 bottomRight: Radius.circular(12),
//                               ),
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Obx(() => Text(
//                                       controller.getPaginationText(),
//                                       style: TextStyle(
//                                         color: isDark
//                                             ? Colors.grey[300]
//                                             : Colors.grey[600],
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
//                                         borderRadius: BorderRadius.all(
//                                             Radius.circular(8)),
//                                       ),
//                                       child: TextButton(
//                                         onPressed: controller.canGoPrevious
//                                             ? controller.previousPage
//                                             : null,
//                                         style: TextButton.styleFrom(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 16, vertical: 12),
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(8),
//                                           ),
//                                           foregroundColor: Colors.white,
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
//                                         borderRadius: BorderRadius.all(
//                                             Radius.circular(8)),
//                                       ),
//                                       child: TextButton(
//                                         onPressed: controller.canGoNext
//                                             ? controller.nextPage
//                                             : null,
//                                         style: TextButton.styleFrom(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 16, vertical: 12),
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(8),
//                                           ),
//                                           foregroundColor: Colors.white,
//                                         ),
//                                         child: const Text(
//                                           'Next',
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                       ),
//                                     ),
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

// class AdminUsersPage extends StatelessWidget {
//   const AdminUsersPage({super.key});

//   void _showDeleteDialog(String id) {
//     Get.dialog(
//       AlertDialog(
//         title: const Text('Confirm Delete'),
//         content: const Text('Are you sure you want to delete this item?'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               // Add your delete logic here
//               Get.back();
//             },
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminUserController());
//     controller.index();

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: MediaQuery.of(context).size.width > 800 ? 100 : 20,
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
//                             color:
//                                 Theme.of(context).brightness == Brightness.dark
//                                     ? Colors.grey[900]
//                                     : Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.1),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               )
//                             ],
//                           ),
//                           padding: const EdgeInsets.all(10).copyWith(
//                             left: 24,
//                             right: 24,
//                             top: 24,
//                             bottom: 24,
//                           ),
//                           child: LayoutBuilder(
//                             builder: (context, constraints) {
//                               bool isMobile = constraints.maxWidth < 600;
//                               if (isMobile) {
//                                 return Column(
//                                   children: [
//                                     SizedBox(
//                                       height: 48,
//                                       child: TextField(
//                                         decoration: InputDecoration(
//                                           hintText: 'Search',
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
//                                           prefixIcon: const Icon(Icons.search,
//                                               size: 20),
//                                           filled: true,
//                                           fillColor:
//                                               Theme.of(context).brightness ==
//                                                       Brightness.dark
//                                                   ? Colors.grey[800]
//                                                   : Colors.grey[50],
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 12),
//                                     SizedBox(
//                                       height: 48,
//                                       child: InkWell(
//                                         onTap: () {},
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
//                                               horizontal: 16, vertical: 14),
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
//                                             Get.toNamed('/admin/users/create'),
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
//                                               horizontal: 16, vertical: 14),
//                                           child: const Center(
//                                             child: Row(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 Icon(Icons.add,
//                                                     size: 20,
//                                                     color: Colors.white),
//                                                 SizedBox(width: 8),
//                                                 Text(
//                                                   'Add New',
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
//                                     // Search field and button group
//                                     Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         SizedBox(
//                                           width: constraints.maxWidth > 1200
//                                               ? 400
//                                               : 300,
//                                           height: 52,
//                                           child: TextField(
//                                             decoration: InputDecoration(
//                                               hintText: 'Search',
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
//                                               prefixIcon: const Icon(
//                                                   Icons.search,
//                                                   size: 20),
//                                               filled: true,
//                                               fillColor: Theme.of(context)
//                                                           .brightness ==
//                                                       Brightness.dark
//                                                   ? Colors.grey[800]
//                                                   : Colors.grey[50],
//                                             ),
//                                           ),
//                                         ),
//                                         const SizedBox(width: 12),
//                                         SizedBox(
//                                           height: 52,
//                                           child: InkWell(
//                                             onTap: () {},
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
//                                                       horizontal: 24,
//                                                       vertical: 14),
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
//                   SizedBox(
//                     height: 300,
//                     child: Card(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       elevation: 4,
//                       child: Obx(() => controller.isLoading.value
//                           ? const Center(child: CircularProgressIndicator())
//                           : Column(
//                               children: [
//                                 Expanded(
//                                   child: ClipRRect(
//                                     borderRadius: BorderRadius.circular(12),
//                                     child: LayoutBuilder(
//                                       builder: (context, constraints) {
//                                         return SingleChildScrollView(
//                                           scrollDirection: Axis.horizontal,
//                                           child: ConstrainedBox(
//                                             constraints: BoxConstraints(
//                                               minWidth: constraints.maxWidth,
//                                             ),
//                                             child: SingleChildScrollView(
//                                                 scrollDirection: Axis.vertical,
//                                                 child: DataTable(
//                                                   columnSpacing: 20,
//                                                   headingRowColor:
//                                                       MaterialStateProperty.all(
//                                                     const Color(0xFF0891B2),
//                                                   ),
//                                                   columns: const [
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(Icons.person,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'NAME',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(Icons.email,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'EMAIL',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(
//                                                               Icons
//                                                                   .account_circle,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'USERNAME',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(
//                                                               Icons
//                                                                   .admin_panel_settings,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'ROLE',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(Icons.toggle_on,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'STATUS',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(
//                                                               Icons
//                                                                   .calendar_today,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'CREATED AT',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     DataColumn(
//                                                       label: Row(
//                                                         children: [
//                                                           Icon(
//                                                               Icons
//                                                                   .settings_outlined,
//                                                               size: 16,
//                                                               color:
//                                                                   Colors.white),
//                                                           SizedBox(width: 8),
//                                                           Text(
//                                                             'ACTIONS',
//                                                             style: TextStyle(
//                                                               color:
//                                                                   Colors.white,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                               fontSize: 12,
//                                                               letterSpacing:
//                                                                   0.5,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ],
//                                                   rows: (controller.users ?? [])
//                                                       .map((item) => DataRow(
//                                                             color:
//                                                                 MaterialStateProperty
//                                                                     .resolveWith<
//                                                                         Color?>(
//                                                               (Set<MaterialState>
//                                                                   states) {
//                                                                 if (states.contains(
//                                                                     MaterialState
//                                                                         .hovered)) {
//                                                                   return Colors
//                                                                       .grey[50];
//                                                                 }
//                                                                 return null;
//                                                               },
//                                                             ),
//                                                             cells: [
//                                                               DataCell(
//                                                                 Container(
//                                                                   padding: const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           12,
//                                                                       vertical:
//                                                                           4),
//                                                                   child: Text(
//                                                                     item?.name
//                                                                             ?.toString() ??
//                                                                         '',
//                                                                     style:
//                                                                         TextStyle(
//                                                                       color: Colors
//                                                                               .blue[
//                                                                           800],
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w500,
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                               DataCell(
//                                                                 Container(
//                                                                   padding: const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           12,
//                                                                       vertical:
//                                                                           4),
//                                                                   child: Text(
//                                                                     item?.email
//                                                                             ?.toString() ??
//                                                                         '',
//                                                                     style:
//                                                                         TextStyle(
//                                                                       color: Colors
//                                                                               .blue[
//                                                                           800],
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w500,
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                               DataCell(
//                                                                 Container(
//                                                                   padding: const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           12,
//                                                                       vertical:
//                                                                           4),
//                                                                   child: Text(
//                                                                     item?.username
//                                                                             ?.toString() ??
//                                                                         '',
//                                                                     style:
//                                                                         TextStyle(
//                                                                       color: Colors
//                                                                               .blue[
//                                                                           800],
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w500,
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                               DataCell(
//                                                                 Row(
//                                                                   children: [
//                                                                     Container(
//                                                                       padding:
//                                                                           const EdgeInsets
//                                                                               .all(
//                                                                               5),
//                                                                       decoration:
//                                                                           BoxDecoration(
//                                                                         color: Colors
//                                                                             .green[100],
//                                                                         borderRadius:
//                                                                             BorderRadius.circular(12),
//                                                                       ),
//                                                                       child:
//                                                                           Icon(
//                                                                         Icons
//                                                                             .admin_panel_settings,
//                                                                         size:
//                                                                             15,
//                                                                         color: Colors
//                                                                             .green[600],
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                         width:
//                                                                             16),
//                                                                     Text(
//                                                                       item?.role
//                                                                               ?.toString() ??
//                                                                           '',
//                                                                       style:
//                                                                           TextStyle(
//                                                                         fontWeight:
//                                                                             FontWeight.w500,
//                                                                         color: Colors
//                                                                             .grey[500],
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                               DataCell(
//                                                                 Row(
//                                                                   children: [
//                                                                     Container(
//                                                                       padding:
//                                                                           const EdgeInsets
//                                                                               .all(
//                                                                               5),
//                                                                       decoration:
//                                                                           BoxDecoration(
//                                                                         color: (item?.isActive?.toString() ==
//                                                                                 'true')
//                                                                             ? Colors.green[100]
//                                                                             : Colors.red[100],
//                                                                         borderRadius:
//                                                                             BorderRadius.circular(12),
//                                                                       ),
//                                                                       child:
//                                                                           Icon(
//                                                                         (item?.isActive?.toString() ==
//                                                                                 'true')
//                                                                             ? Icons.check
//                                                                             : Icons.close,
//                                                                         size:
//                                                                             15,
//                                                                         color: (item?.isActive?.toString() ==
//                                                                                 'true')
//                                                                             ? Colors.green[600]
//                                                                             : Colors.red[600],
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                         width:
//                                                                             16),
//                                                                     Text(
//                                                                       (item?.isActive?.toString() ==
//                                                                               'true')
//                                                                           ? 'Active'
//                                                                           : 'Inactive',
//                                                                       style:
//                                                                           TextStyle(
//                                                                         fontWeight:
//                                                                             FontWeight.w500,
//                                                                         color: (item?.isActive?.toString() ==
//                                                                                 'true')
//                                                                             ? Colors.green[600]
//                                                                             : Colors.red[600],
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                               DataCell(
//                                                                 Row(
//                                                                   children: [
//                                                                     Container(
//                                                                       padding:
//                                                                           const EdgeInsets
//                                                                               .all(
//                                                                               5),
//                                                                       decoration:
//                                                                           BoxDecoration(
//                                                                         color: Colors
//                                                                             .blue[100],
//                                                                         borderRadius:
//                                                                             BorderRadius.circular(12),
//                                                                       ),
//                                                                       child:
//                                                                           Icon(
//                                                                         Icons
//                                                                             .calendar_today,
//                                                                         size:
//                                                                             15,
//                                                                         color: Colors
//                                                                             .blue[600],
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                         width:
//                                                                             16),
//                                                                     Text(
//                                                                       item?.createdAt
//                                                                               ?.toString() ??
//                                                                           '',
//                                                                       style:
//                                                                           TextStyle(
//                                                                         fontWeight:
//                                                                             FontWeight.w500,
//                                                                         color: Colors
//                                                                             .grey[500],
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                               DataCell(
//                                                                 Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     IconButton(
//                                                                       icon:
//                                                                           Container(
//                                                                         padding: const EdgeInsets
//                                                                             .all(
//                                                                             4),
//                                                                         decoration:
//                                                                             BoxDecoration(
//                                                                           shape:
//                                                                               BoxShape.circle,
//                                                                           color: Colors
//                                                                               .indigo[100]
//                                                                               ?.withOpacity(0.5),
//                                                                         ),
//                                                                         child:
//                                                                             const Icon(
//                                                                           Icons
//                                                                               .edit_outlined,
//                                                                           size:
//                                                                               20,
//                                                                           color:
//                                                                               Colors.indigo,
//                                                                         ),
//                                                                       ),
//                                                                       onPressed:
//                                                                           () =>
//                                                                               Get.toNamed('/admin/users/edit/${item.id}'),
//                                                                     ),
//                                                                     IconButton(
//                                                                       icon:
//                                                                           Container(
//                                                                         padding: const EdgeInsets
//                                                                             .all(
//                                                                             4),
//                                                                         decoration:
//                                                                             BoxDecoration(
//                                                                           shape:
//                                                                               BoxShape.circle,
//                                                                           color: Colors
//                                                                               .red[100]
//                                                                               ?.withOpacity(0.5),
//                                                                         ),
//                                                                         child:
//                                                                             const Icon(
//                                                                           Icons
//                                                                               .delete_outlined,
//                                                                           size:
//                                                                               20,
//                                                                           color:
//                                                                               Colors.red,
//                                                                         ),
//                                                                       ),
//                                                                       onPressed:
//                                                                           () =>
//                                                                               _showDeleteDialog(item.id),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ))
//                                                       .toList(),
//                                                 )),
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ),
//                                 const Divider(height: 1, thickness: 2),
//                                 Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       const Text(
//                                         'Showing 1 to 5 of 10 results',
//                                         style: TextStyle(color: Colors.grey),
//                                       ),
//                                       Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           SizedBox(
//                                             height: 48,
//                                             child: TextButton(
//                                               onPressed: () {},
//                                               style: TextButton.styleFrom(
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 shape: RoundedRectangleBorder(
//                                                   borderRadius:
//                                                       BorderRadius.circular(8),
//                                                 ),
//                                                 backgroundColor:
//                                                     Colors.transparent,
//                                               ),
//                                               child: Container(
//                                                 decoration: BoxDecoration(
//                                                   gradient:
//                                                       const LinearGradient(
//                                                     colors: [
//                                                       Color(0xFF0891B2),
//                                                       Color(0xFF1D4ED8),
//                                                     ],
//                                                     begin: Alignment.centerLeft,
//                                                     end: Alignment.centerRight,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(8),
//                                                   boxShadow: [
//                                                     BoxShadow(
//                                                       color: Colors.black
//                                                           .withOpacity(0.1),
//                                                       blurRadius: 4,
//                                                       offset:
//                                                           const Offset(0, 2),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 child: const Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       horizontal: 22,
//                                                       vertical: 8),
//                                                   child: Text(
//                                                     'Previous',
//                                                     style: TextStyle(
//                                                         color: Colors.white),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                           const SizedBox(width: 4),
//                                           SizedBox(
//                                             height: 48,
//                                             child: TextButton(
//                                               onPressed: () {},
//                                               style: TextButton.styleFrom(
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 shape: RoundedRectangleBorder(
//                                                   borderRadius:
//                                                       BorderRadius.circular(8),
//                                                 ),
//                                                 backgroundColor:
//                                                     Colors.transparent,
//                                               ),
//                                               child: Container(
//                                                 decoration: BoxDecoration(
//                                                   gradient:
//                                                       const LinearGradient(
//                                                     colors: [
//                                                       Color(0xFF0891B2),
//                                                       Color(0xFF1D4ED8),
//                                                     ],
//                                                     begin: Alignment.centerLeft,
//                                                     end: Alignment.centerRight,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(8),
//                                                   boxShadow: [
//                                                     BoxShadow(
//                                                       color: Colors.black
//                                                           .withOpacity(0.1),
//                                                       blurRadius: 4,
//                                                       offset:
//                                                           const Offset(0, 2),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 child: const Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       horizontal: 16,
//                                                       vertical: 8),
//                                                   child: Text(
//                                                     'Next',
//                                                     style: TextStyle(
//                                                         color: Colors.white),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             )),
//                     ),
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

//   Color _getStatusColor(String? status) {
//     switch (status?.toLowerCase()) {
//       case 'active':
//       case 'confirmed':
//       case 'approved':
//         return Colors.green;
//       case 'pending':
//       case 'waiting':
//         return Colors.orange;
//       case 'cancelled':
//       case 'rejected':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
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
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:get/get.dart';
// import '../../controllers/admin/admin_user_controller.dart';
// import '../../app_layout.dart';

// class AdminUsersPage extends StatelessWidget {
//   const AdminUsersPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminUserController());
//     controller.index();

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: MediaQuery.of(context).size.width > 800
//                       ? 100 // More padding for large screens
//                       : 20, // Default padding for smaller screens
//                   vertical: 50,
//                 ),
//                 child: Column(
//                   children: [
//                     LayoutBuilder(
//                       builder: (context, constraints) {
//                         bool isMobile = constraints.maxWidth <
//                             600; // Check if it's a small screen

//                         return Align(
//                           alignment: Alignment
//                               .centerLeft, // Prevents full-width expansion
//                           child: Padding(
//                             padding: const EdgeInsets.all(0.0),
//                             child: Row(
//                               mainAxisSize: MainAxisSize
//                                   .min, // Ensures Row only takes necessary space
//                               children: [
//                                 Container(
//                                   width: isMobile
//                                       ? constraints.maxWidth - 105
//                                       : 300, // ✅ 300px on large screens
//                                   height: 48, // Ensure same height as button
//                                   child: TextField(
//                                     decoration: InputDecoration(
//                                       hintText: 'Search...',
//                                       border: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(8),
//                                         borderSide: const BorderSide(
//                                             color: Colors.grey),
//                                       ),
//                                       contentPadding:
//                                           const EdgeInsets.symmetric(
//                                               horizontal: 12, vertical: 14),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(
//                                     width: 8), // Space between search & button
//                                 SizedBox(
//                                   height: 48, // Match height with search field
//                                   child: ElevatedButton(
//                                     onPressed: () => (),
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors
//                                           .cyan[700], // Cyan-700 button color
//                                       foregroundColor:
//                                           Colors.white, // White text color
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadius.circular(8)),
//                                     ),
//                                     child: const Text('Search'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),

//                     const SizedBox(height: 20), // Space below search bar

//                     const SizedBox(height: 16), // Space below search bar

//                     Container(
//                         height: 450,
//                         child: Card(
//                             margin: const EdgeInsets.all(8),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12)),
//                             elevation: 4,
//                             child: Padding(
//                                 padding: const EdgeInsets.all(12),
//                                 child: Obx(() => controller.isLoading.value
//                                     ? const Center(
//                                         child: CircularProgressIndicator())
//                                     : LayoutBuilder(
//                                         builder: (context, constraints) {
//                                         return SingleChildScrollView(
//                                           scrollDirection: Axis
//                                               .horizontal, // Horizontal scrolling enabled
//                                           child: ConstrainedBox(
//                                             constraints: BoxConstraints(
//                                               minWidth: constraints
//                                                   .maxWidth, // Full width on large screens
//                                               maxWidth: constraints
//                                                   .maxWidth, // Prevents overflow issues on small screens
//                                             ),
//                                             child: SingleChildScrollView(
//                                               scrollDirection: Axis
//                                                   .vertical, // Enables vertical scrolling
//                                               child: DataTable(
//                                                 columnSpacing: 20,
//                                                 headingRowColor:
//                                                     MaterialStateProperty.all(
//                                                         Colors.cyan[700]),
//                                                 columns: [
//                                                   DataColumn(
//                                                       label: Text('Name',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Email',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Username',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Role',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Is Active',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Created At',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   const DataColumn(
//                                                       label: Text('Actions')),
//                                                 ],
//                                                 rows: (controller.users ?? [])
//                                                     .map((item) => DataRow(
//                                                           cells: [
//                                                             DataCell(Text(
//                                                               (item?.name?.toString() ??
//                                                                               '')
//                                                                           .length >
//                                                                       15
//                                                                   ? '${item?.name?.toString().substring(0, 15)}...'
//                                                                   : (item?.name
//                                                                           ?.toString() ??
//                                                                       ''),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             )),
//                                                             DataCell(Text(
//                                                               (item?.email?.toString() ??
//                                                                               '')
//                                                                           .length >
//                                                                       15
//                                                                   ? '${item?.email?.toString().substring(0, 15)}...'
//                                                                   : (item?.email
//                                                                           ?.toString() ??
//                                                                       ''),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             )),
//                                                             DataCell(Text(
//                                                               (item?.username?.toString() ??
//                                                                               '')
//                                                                           .length >
//                                                                       15
//                                                                   ? '${item?.username?.toString().substring(0, 15)}...'
//                                                                   : (item?.username
//                                                                           ?.toString() ??
//                                                                       ''),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             )),
//                                                             DataCell(Text(
//                                                               (item?.role?.toString() ??
//                                                                               '')
//                                                                           .length >
//                                                                       15
//                                                                   ? '${item?.role?.toString().substring(0, 15)}...'
//                                                                   : (item?.role
//                                                                           ?.toString() ??
//                                                                       ''),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             )),
//                                                             DataCell(Text(
//                                                               (item?.isActive?.toString() ??
//                                                                               '')
//                                                                           .length >
//                                                                       15
//                                                                   ? '${item?.isActive?.toString().substring(0, 15)}...'
//                                                                   : (item?.isActive
//                                                                           ?.toString() ??
//                                                                       ''),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             )),
//                                                             DataCell(Text(
//                                                               (item?.createdAt?.toString() ??
//                                                                               '')
//                                                                           .length >
//                                                                       15
//                                                                   ? '${item?.createdAt?.toString().substring(0, 15)}...'
//                                                                   : (item?.createdAt
//                                                                           ?.toString() ??
//                                                                       ''),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             )),
//                                                             DataCell(Row(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 IconButton(
//                                                                   icon: const Icon(
//                                                                       Icons
//                                                                           .edit,
//                                                                       color: Colors
//                                                                           .green),
//                                                                   onPressed: () =>
//                                                                       Get.toNamed(
//                                                                           '/admin/users/edit/${item.id}'),
//                                                                 ),
//                                                               ],
//                                                             )),
//                                                           ],
//                                                         ))
//                                                     .toList(),
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       }))))),
//                   ],
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }
