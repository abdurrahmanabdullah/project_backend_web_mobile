import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/department/presentation/bloc/admin_department_controller.dart';

class AdminDepartmentsPage extends StatelessWidget {
  const AdminDepartmentsPage({super.key});

  void _showDeleteDialog(String id, AdminDepartmentController controller) {
    Get.dialog(
      AlertDialog(
        title:
            const Text('Confirm Delete', style: TextStyle(color: Colors.black)),
        content: const Text('Are you sure you want to delete this department?',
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
    final controller = Get.put(AdminDepartmentController());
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
                horizontal: MediaQuery.of(context).size.width > 800 ? 20 : 20,
                vertical: 10,
              ),
              child: Column(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isMobile = constraints.maxWidth < 600;
                      return Align(
                        alignment: Alignment.centerLeft,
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
                                              : Colors.black54,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide
                                              .none, // Remove border color
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide
                                              .none, // Remove border color
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide
                                              .none, // Remove border color
                                        ),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 14,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.search,
                                          size: 20,
                                          color: iconColor,
                                        ),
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
                                              color:
                                                  Colors.black.withOpacity(0.1),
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
                                          '/admin/departments/create'),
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
                                              color:
                                                  Colors.black.withOpacity(0.1),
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
                                            ? 300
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
                                            padding: const EdgeInsets.symmetric(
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
                                      onTap: () => Get.toNamed(
                                          '/admin/departments/create'),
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
                                              color:
                                                  Colors.black.withOpacity(0.1),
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

                      final dataToShow = controller.filteredDepartments;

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
                                      ? 'No departments found for "${controller.searchQuery.value}"'
                                      : 'No departments available',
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
                                child: Container(
                                  constraints: BoxConstraints(
                                    minWidth: MediaQuery.of(context)
                                            .size
                                            .width -
                                        (MediaQuery.of(context).size.width > 800
                                            ? 260
                                            : 40),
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
                                        // Theme(
                                        //   data: Theme.of(context).copyWith(
                                        //     dataTableTheme: DataTableThemeData(
                                        //       // headingRowColor:
                                        //       //     MaterialStateProperty.resolveWith<Color?>(
                                        //       //   (Set<MaterialState> states) {
                                        //       //     if (isDark) {
                                        //       //       return const Color(0xFF292A2D);
                                        //       //     }
                                        //       //     return  const LinearGradient(
                                        //       //       colors: [
                                        //       //         Color(0xFF0891B2),
                                        //       //         Color(0xFF1D4ED8),
                                        //       //       ],
                                        //       //       begin: Alignment.centerLeft,
                                        //       //       end: Alignment.centerRight,
                                        //       //     );
                                        //       //   },
                                        //       headingRowColor: MaterialStateProperty
                                        //           .resolveWith<Color?>(
                                        //         (Set<MaterialState> states) {
                                        //           return isDark
                                        //               ? const Color(0xFF374151)
                                        //               : Colors.grey[200];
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
                                        child: DataTable(
                                          showCheckboxColumn: false,
                                          columnSpacing: 0,
                                          horizontalMargin: 0,
                                          columns: [
                                            DataColumn(
                                              label: Container(
                                                width: 200,
                                                decoration: const BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(12),
                                                  ),
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 16),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                        Icons.business_outlined,
                                                        size: 16,
                                                        color: headerTextColor),
                                                    const SizedBox(width: 8),
                                                    Text('DEPARTMENT NAME',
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
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 16),
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.calendar_today,
                                                        size: 16,
                                                        color: headerTextColor),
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
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 16),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                        Icons.settings_outlined,
                                                        size: 16,
                                                        color: headerTextColor),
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
                                                          const EdgeInsets.only(
                                                              left: 16.0),
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 16,
                                                                vertical: 8),
                                                        child: Text(
                                                          item.name,
                                                          style: TextStyle(
                                                            color: isDark
                                                                ? const Color(
                                                                    0xFFECFEFF)
                                                                : Colors.black,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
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
                                                ),
                                                DataCell(
                                                  MouseRegion(
                                                    cursor: SystemMouseCursors
                                                        .click,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 16.0),
                                                      child: SizedBox(
                                                        width: 120,
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            IconButton(
                                                              icon: Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(6),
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
                                                                      '/admin/departments/edit/${item.id}'),
                                                            ),
                                                            IconButton(
                                                              icon: Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(6),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Colors
                                                                      .red[100],
                                                                  shape: BoxShape
                                                                      .circle,
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .delete_outlined,
                                                                  size: 16,
                                                                  color: Colors
                                                                      .red[600],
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
                            ),
                          ),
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
                                                  decoration:
                                                      const BoxDecoration(
                                                    gradient: LinearGradient(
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
                                                        BorderRadius.all(
                                                            Radius.circular(8)),
                                                  ),
                                                  child: TextButton(
                                                    onPressed:
                                                        controller.canGoPrevious
                                                            ? controller
                                                                .previousPage
                                                            : null,
                                                    style: TextButton.styleFrom(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                        horizontal:
                                                            isMobile ? 15 : 16,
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
                                                              .withOpacity(0.6),
                                                    ),
                                                    child: Text(
                                                      'Previous',
                                                      style: TextStyle(
                                                        fontSize:
                                                            isMobile ? 13 : 14,
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                                SizedBox(
                                                    width: isMobile ? 8 : 12),

                                                // Next Button
                                                Container(
                                                  decoration:
                                                      const BoxDecoration(
                                                    gradient: LinearGradient(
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
                                                        BorderRadius.all(
                                                            Radius.circular(8)),
                                                  ),
                                                  child: TextButton(
                                                    onPressed: controller
                                                            .canGoNext
                                                        ? controller.nextPage
                                                        : null,
                                                    style: TextButton.styleFrom(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                        horizontal:
                                                            isMobile ? 20 : 16,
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
                                                              .withOpacity(0.6),
                                                    ),
                                                    child: Text(
                                                      'Next',
                                                      style: TextStyle(
                                                        fontSize:
                                                            isMobile ? 13 : 14,
                                                      ),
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
                            // child: Row(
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
// class AdminDepartmentsPage extends StatelessWidget {
//   const AdminDepartmentsPage({super.key});

//   void _showDeleteDialog(String id, AdminDepartmentController controller) {
//     Get.dialog(
//       AlertDialog(
//         title: const Text('Confirm Delete'),
//         content: const Text('Are you sure you want to delete this department?'),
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
//     final controller = Get.put(AdminDepartmentController());
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: MediaQuery.of(context).size.width > 800 ? 130 : 20,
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
//                                 isDark ? const Color(0xFF0D1C30) : Colors.white,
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
//                                         onTap: () => Get.toNamed(
//                                             '/admin/departments/create'),
//                                         child: Container(
//                                           padding: const EdgeInsets.symmetric(
//                                             horizontal: 16,
//                                             vertical: 14,
//                                           ), // ✅ padding belongs to Container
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
//                                               ? 280
//                                               : 250,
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
//                                                   ? const Color(0xFF1F2937)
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
//                                         onTap: () => Get.toNamed(
//                                             '/admin/departments/create'),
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
//                             color:
//                                 isDark ? const Color(0xFF0D1C30) : Colors.white,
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

//                       final dataToShow = controller.filteredDepartments;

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
//                                       ? 'No departments found for "${controller.searchQuery.value}"'
//                                       : 'No departments available',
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
//                                                     ? const Color(0xFF0D1C30)
//                                                     : Colors.white;
//                                               }
//                                               return isDark
//                                                   ? const Color(0xFF0D1C30)
//                                                   : Colors.white;
//                                             },
//                                           ),
//                                         ),
//                                       ),
//                                       child: Theme(
//                                         data: Theme.of(context).copyWith(
//                                           dataTableTheme:
//                                               const DataTableThemeData(
//                                             dataRowMinHeight:
//                                                 64, // You can adjust this value as needed
//                                             dataRowMaxHeight: 72,
//                                           ),
//                                         ),
//                                         child: DataTable(
//                                           columnSpacing: 0,
//                                           horizontalMargin: 0,
//                                           headingTextStyle: const TextStyle(
//                                             color: Colors.white,
//                                             fontWeight: FontWeight.w600,
//                                             fontSize: 13,
//                                           ),
//                                           columns: [
//                                             DataColumn(
//                                               label: Container(
//                                                 width: 200,
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                 child: const Row(
//                                                   children: [
//                                                     Icon(
//                                                         Icons.business_outlined,
//                                                         size: 16,
//                                                         color: Colors.white),
//                                                     SizedBox(width: 8),
//                                                     Text('DEPARTMENT NAME'),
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
//                                                 child: const Row(
//                                                   children: [
//                                                     Icon(Icons.calendar_today,
//                                                         size: 16,
//                                                         color: Colors.white),
//                                                     SizedBox(width: 8),
//                                                     Text('CREATED AT'),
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
//                                                 child: const Row(
//                                                   children: [
//                                                     Icon(
//                                                         Icons.settings_outlined,
//                                                         size: 16,
//                                                         color: Colors.white),
//                                                     SizedBox(width: 8),
//                                                     Text('ACTIONS'),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                           rows: dataToShow.map((item) {
//                                             return DataRow(
//                                               cells: [
//                                                 DataCell(
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             left: 16.0),
//                                                     child: Container(
//                                                       padding: const EdgeInsets
//                                                           .symmetric(
//                                                           horizontal: 16,
//                                                           vertical: 8),
//                                                       decoration: BoxDecoration(
//                                                         color: isDark
//                                                             ? const Color(
//                                                                 0xFF164E63)
//                                                             : Colors.blue[100],
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(50),
//                                                       ),
//                                                       child: Text(
//                                                         item.name,
//                                                         style: TextStyle(
//                                                           color: isDark
//                                                               ? const Color(
//                                                                   0xFFECFEFF)
//                                                               : Colors
//                                                                   .blue[800],
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                         ),
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 DataCell(
//                                                   SizedBox(
//                                                     width: 150,
//                                                     child: Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               left: 16.0),
//                                                       child: Row(
//                                                         children: [
//                                                           Container(
//                                                             padding:
//                                                                 const EdgeInsets
//                                                                     .all(8),
//                                                             decoration:
//                                                                 BoxDecoration(
//                                                               color: isDark
//                                                                   ? Colors
//                                                                       .blue[900]
//                                                                   : Colors.blue[
//                                                                       100],
//                                                               borderRadius:
//                                                                   BorderRadius
//                                                                       .circular(
//                                                                           8),
//                                                             ),
//                                                             child: const Icon(
//                                                               Icons
//                                                                   .calendar_today_outlined,
//                                                               size: 20,
//                                                               color:
//                                                                   Colors.white,
//                                                             ),
//                                                           ),
//                                                           const SizedBox(
//                                                               width: 8),
//                                                           Flexible(
//                                                             child: Column(
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .start,
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 Text(
//                                                                   _formatDate(item
//                                                                       .createdAt),
//                                                                   style:
//                                                                       TextStyle(
//                                                                     color: isDark
//                                                                         ? Colors
//                                                                             .white
//                                                                         : Colors
//                                                                             .grey[800],
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .w500,
//                                                                     fontSize:
//                                                                         15,
//                                                                   ),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 ),
//                                                                 SizedBox(
//                                                                   height: 5,
//                                                                 ),
//                                                                 Text(
//                                                                   _formatTime(item
//                                                                       .createdAt),
//                                                                   style:
//                                                                       TextStyle(
//                                                                     color: isDark
//                                                                         ? Colors
//                                                                             .white70
//                                                                         : Colors
//                                                                             .grey[600],
//                                                                     fontSize:
//                                                                         13,
//                                                                   ),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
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
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             left: 16.0),
//                                                     child: SizedBox(
//                                                       width: 120,
//                                                       child: Row(
//                                                         mainAxisSize:
//                                                             MainAxisSize.min,
//                                                         children: [
//                                                           IconButton(
//                                                             icon: Container(
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .all(6),
//                                                               decoration:
//                                                                   BoxDecoration(
//                                                                 color: Colors
//                                                                         .indigo[
//                                                                     100],
//                                                                 shape: BoxShape
//                                                                     .circle,
//                                                               ),
//                                                               child: Icon(
//                                                                 Icons
//                                                                     .edit_outlined,
//                                                                 size: 16,
//                                                                 color: Colors
//                                                                         .indigo[
//                                                                     600],
//                                                               ),
//                                                             ),
//                                                             onPressed: () =>
//                                                                 Get.toNamed(
//                                                                     '/admin/departments/edit/${item.id}'),
//                                                           ),
//                                                           IconButton(
//                                                             icon: Container(
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .all(6),
//                                                               decoration:
//                                                                   BoxDecoration(
//                                                                 color: Colors
//                                                                     .red[100],
//                                                                 shape: BoxShape
//                                                                     .circle,
//                                                               ),
//                                                               child: Icon(
//                                                                 Icons
//                                                                     .delete_outlined,
//                                                                 size: 16,
//                                                                 color: Colors
//                                                                     .red[600],
//                                                               ),
//                                                             ),
//                                                             onPressed: () =>
//                                                                 _showDeleteDialog(
//                                                                     item.id,
//                                                                     controller),
//                                                           ),
//                                                         ],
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
//                                           disabledForegroundColor:
//                                               Colors.white.withOpacity(0.6),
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
//                                           disabledForegroundColor:
//                                               Colors.white.withOpacity(0.6),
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
//
////---------------------------ui done
// class AdminDepartmentsPage extends StatelessWidget {
//   const AdminDepartmentsPage({super.key});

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
//     final controller = Get.put(AdminDepartmentController());
//     // controller.index();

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
//                               ),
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
//                                         onTap: () => Get.toNamed(
//                                             '/admin/departments/create'),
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
//                                               : 300, // Smaller width on large screens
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

//                                     // Spacer to push the Add New button to the right
//                                     const Expanded(child: SizedBox()),

//                                     // Add New button
//                                     SizedBox(
//                                       height: 52,
//                                       child: InkWell(
//                                         onTap: () => Get.toNamed(
//                                             '/admin/departments/create'),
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
//                                               horizontal: 24, vertical: 14),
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
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   SizedBox(
//                     height: 400,
//                     child: Card(
//                       shape: RoundedRectangleBorder(
//                         borderRadius:
//                             BorderRadius.circular(12), // All corners rounded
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
//                                               scrollDirection: Axis.vertical,
//                                               child: DataTable(
//                                                 columnSpacing: 20,
//                                                 headingRowColor:
//                                                     MaterialStateProperty.all(
//                                                   const Color(0xFF0891B2),
//                                                 ),
//                                                 columns: const [
//                                                   DataColumn(
//                                                     label: Row(
//                                                       children: [
//                                                         Icon(
//                                                             Icons
//                                                                 .person_outline,
//                                                             size: 16,
//                                                             color:
//                                                                 Colors.white),
//                                                         SizedBox(width: 8),
//                                                         Text(
//                                                           'NAME',
//                                                           style: TextStyle(
//                                                             color: Colors.white,
//                                                             fontWeight:
//                                                                 FontWeight.bold,
//                                                             fontSize: 12,
//                                                             letterSpacing: 0.5,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   DataColumn(
//                                                     label: Row(
//                                                       children: [
//                                                         Icon(
//                                                             Icons
//                                                                 .calendar_today_outlined,
//                                                             size: 16,
//                                                             color:
//                                                                 Colors.white),
//                                                         SizedBox(width: 8),
//                                                         Text(
//                                                           'CREATED AT',
//                                                           style: TextStyle(
//                                                             color: Colors.white,
//                                                             fontWeight:
//                                                                 FontWeight.bold,
//                                                             fontSize: 12,
//                                                             letterSpacing: 0.5,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   DataColumn(
//                                                     label: Row(
//                                                       children: [
//                                                         Icon(
//                                                             Icons
//                                                                 .settings_outlined,
//                                                             size: 16,
//                                                             color:
//                                                                 Colors.white),
//                                                         SizedBox(width: 8),
//                                                         Text(
//                                                           'ACTIONS',
//                                                           style: TextStyle(
//                                                             color: Colors.white,
//                                                             fontWeight:
//                                                                 FontWeight.bold,
//                                                             fontSize: 12,
//                                                             letterSpacing: 0.5,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ],
//                                                 rows:
//                                                     (controller.departments ??
//                                                             [])
//                                                         .map((item) => DataRow(
//                                                               color: MaterialStateProperty
//                                                                   .resolveWith<
//                                                                       Color?>(
//                                                                 (Set<MaterialState>
//                                                                     states) {
//                                                                   if (states.contains(
//                                                                       MaterialState
//                                                                           .hovered)) {
//                                                                     return Colors
//                                                                         .grey[50];
//                                                                   }
//                                                                   return null;
//                                                                 },
//                                                               ),
//                                                               cells: [
//                                                                 DataCell(
//                                                                   Container(
//                                                                     padding: const EdgeInsets
//                                                                         .symmetric(
//                                                                         horizontal:
//                                                                             12,
//                                                                         vertical:
//                                                                             4),
//                                                                     decoration:
//                                                                         BoxDecoration(
//                                                                       color: Colors
//                                                                               .cyan[
//                                                                           100],
//                                                                       borderRadius:
//                                                                           BorderRadius.circular(
//                                                                               20),
//                                                                     ),
//                                                                     child: Text(
//                                                                       item?.name
//                                                                               ?.toString() ??
//                                                                           '',
//                                                                       style:
//                                                                           TextStyle(
//                                                                         color: Colors
//                                                                             .cyan[800],
//                                                                         fontWeight:
//                                                                             FontWeight.w500,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                                 DataCell(
//                                                                   Row(
//                                                                     children: [
//                                                                       Container(
//                                                                         padding: const EdgeInsets
//                                                                             .all(
//                                                                             8),
//                                                                         decoration:
//                                                                             BoxDecoration(
//                                                                           color:
//                                                                               Colors.blue[100],
//                                                                           borderRadius:
//                                                                               BorderRadius.circular(8),
//                                                                         ),
//                                                                         child:
//                                                                             Icon(
//                                                                           Icons
//                                                                               .calendar_today_outlined,
//                                                                           size:
//                                                                               20,
//                                                                           color:
//                                                                               Colors.blue[600],
//                                                                         ),
//                                                                       ),
//                                                                       const SizedBox(
//                                                                           width:
//                                                                               16),
//                                                                       Column(
//                                                                         crossAxisAlignment:
//                                                                             CrossAxisAlignment.start,
//                                                                         mainAxisSize:
//                                                                             MainAxisSize.min,
//                                                                         children: [
//                                                                           Text(
//                                                                             _formatDate(item?.createdAt),
//                                                                             style:
//                                                                                 TextStyle(
//                                                                               fontWeight: FontWeight.w500,
//                                                                               color: Colors.grey[500],
//                                                                             ),
//                                                                           ),
//                                                                           Text(
//                                                                             _formatTime(item?.createdAt),
//                                                                             style:
//                                                                                 TextStyle(
//                                                                               fontSize: 12,
//                                                                               color: Colors.grey[500],
//                                                                             ),
//                                                                           ),
//                                                                         ],
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                                 DataCell(
//                                                                   Row(
//                                                                     mainAxisSize:
//                                                                         MainAxisSize
//                                                                             .min,
//                                                                     children: [
//                                                                       IconButton(
//                                                                         icon:
//                                                                             Container(
//                                                                           padding: const EdgeInsets
//                                                                               .all(
//                                                                               4),
//                                                                           decoration:
//                                                                               BoxDecoration(
//                                                                             shape:
//                                                                                 BoxShape.circle,
//                                                                             color:
//                                                                                 Colors.indigo[100]?.withOpacity(0.5),
//                                                                           ),
//                                                                           child:
//                                                                               const Icon(
//                                                                             Icons.edit_outlined,
//                                                                             size:
//                                                                                 20,
//                                                                             color:
//                                                                                 Colors.indigo,
//                                                                           ),
//                                                                         ),
//                                                                         onPressed:
//                                                                             () =>
//                                                                                 Get.toNamed('/admin/departments/edit/${item.id}'),
//                                                                       ),
//                                                                       IconButton(
//                                                                         icon:
//                                                                             Container(
//                                                                           padding: const EdgeInsets
//                                                                               .all(
//                                                                               4),
//                                                                           decoration:
//                                                                               BoxDecoration(
//                                                                             shape:
//                                                                                 BoxShape.circle,
//                                                                             color:
//                                                                                 Colors.red[100]?.withOpacity(0.5),
//                                                                           ),
//                                                                           child:
//                                                                               const Icon(
//                                                                             Icons.delete_outlined,
//                                                                             size:
//                                                                                 20,
//                                                                             color:
//                                                                                 Colors.red,
//                                                                           ),
//                                                                         ),
//                                                                         onPressed:
//                                                                             () =>
//                                                                                 _showDeleteDialog(item.id),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ))
//                                                         .toList(),
//                                               ),
//                                             ),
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
//                                                       vertical: 12),
//                                                   child: Text(
//                                                     'Previous',
//                                                     style: TextStyle(
//                                                         color: Colors.white),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                           const SizedBox(width: 5),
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
//                                                       vertical: 12),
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
///-----my code 
// class AdminDepartmentsPage extends StatelessWidget {
//   const AdminDepartmentsPage({super.key});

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
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminDepartmentController());
//     controller.index();

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: MediaQuery.of(context).size.width > 800
//                     ? 100 // More padding for large screens
//                     : 20, // Default padding for smaller screens
//                 vertical: 50,
//               ),
//               child: Column(
//                 children: [
//                   LayoutBuilder(
//                     builder: (context, constraints) {
//                       bool isMobile = constraints.maxWidth < 600;

//                       return Align(
//                         alignment: Alignment.centerLeft,
//                         child: Padding(
//                           padding: const EdgeInsets.all(0.0),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Container(
//                                 width:
//                                     isMobile ? constraints.maxWidth - 105 : 300,
//                                 height: 48,
//                                 child: TextField(
//                                   decoration: InputDecoration(
//                                     hintText: 'Search',
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide:
//                                           const BorderSide(color: Colors.grey),
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         horizontal: 12, vertical: 14),
//                                     prefixIcon: const Icon(Icons.search),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               SizedBox(
//                                 height: 48,
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xFF0891B2), // cyan-600
//                                         Color(0xFF1D4ED8), // blue-700
//                                       ],
//                                       begin: Alignment.centerLeft,
//                                       end: Alignment.centerRight,
//                                     ),
//                                     borderRadius: BorderRadius.circular(8),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.1),
//                                         blurRadius: 4,
//                                         offset: const Offset(0, 2),
//                                       ),
//                                     ],
//                                   ),
//                                   child: ElevatedButton(
//                                     onPressed: () {},
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.transparent,
//                                       shadowColor: Colors.transparent,
//                                       foregroundColor: Colors.white,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 24),
//                                     ),
//                                     child: const Text(
//                                       'Search',
//                                       style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         SizedBox(
//                           height: 48,
//                           child: Container(
//                             decoration: BoxDecoration(
//                               gradient: const LinearGradient(
//                                 colors: [
//                                   Color(0xFF0891B2), // cyan-600
//                                   Color(0xFF1D4ED8), // blue-700
//                                 ],
//                                 begin: Alignment.centerLeft,
//                                 end: Alignment.centerRight,
//                               ),
//                               borderRadius: BorderRadius.circular(8),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.1),
//                                   blurRadius: 4,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: ElevatedButton.icon(
//                               onPressed: () =>
//                                   Get.toNamed('/admin/departments/create'),
//                               icon: const Icon(Icons.add, size: 20),
//                               label: const Text(
//                                 'Add New',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.transparent,
//                                 shadowColor: Colors.transparent,
//                                 foregroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 16),
//                               ),
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                   Container(
//                     height: 450,
//                     child: Card(
//                       // margin: const EdgeInsets.all(8),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12)),
//                       elevation: 4,
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Obx(
//                           () => controller.isLoading.value
//                               ? const Center(child: CircularProgressIndicator())
//                               : LayoutBuilder(
//                                   builder: (context, constraints) {
//                                     return SingleChildScrollView(
//                                       scrollDirection: Axis.horizontal,
//                                       child: ConstrainedBox(
//                                         constraints: BoxConstraints(
//                                           minWidth: constraints.maxWidth,
//                                           maxWidth: constraints.maxWidth,
//                                         ),
//                                         child: SingleChildScrollView(
//                                           scrollDirection: Axis.vertical,
//                                           child: DataTable(
//                                             columnSpacing: 20,
//                                             headingRowColor:
//                                                 MaterialStateProperty.all(
//                                               const Color(
//                                                   0xFF0891B2), // Cyan-600 (from-cyan-600 in your HTML)
//                                             ),
//                                             columns: const [
//                                               DataColumn(
//                                                 label: Row(
//                                                   children: [
//                                                     Icon(Icons.person_outline,
//                                                         size: 16,
//                                                         color: Colors.white),
//                                                     SizedBox(width: 8),
//                                                     Text(
//                                                       'NAME',
//                                                       style: TextStyle(
//                                                         color: Colors.white,
//                                                         fontWeight:
//                                                             FontWeight.bold,
//                                                         fontSize: 12,
//                                                         letterSpacing: 0.5,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               DataColumn(
//                                                 label: Row(
//                                                   children: [
//                                                     Icon(
//                                                         Icons
//                                                             .calendar_today_outlined,
//                                                         size: 16,
//                                                         color: Colors.white),
//                                                     SizedBox(width: 8),
//                                                     Text(
//                                                       'CREATED AT',
//                                                       style: TextStyle(
//                                                         color: Colors.white,
//                                                         fontWeight:
//                                                             FontWeight.bold,
//                                                         fontSize: 12,
//                                                         letterSpacing: 0.5,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               DataColumn(
//                                                 label: Row(
//                                                   children: [
//                                                     Icon(
//                                                         Icons.settings_outlined,
//                                                         size: 16,
//                                                         color: Colors.white),
//                                                     SizedBox(width: 8),
//                                                     Text(
//                                                       'ACTIONS',
//                                                       style: TextStyle(
//                                                         color: Colors.white,
//                                                         fontWeight:
//                                                             FontWeight.bold,
//                                                         fontSize: 12,
//                                                         letterSpacing: 0.5,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ],
//                                             rows: (controller.departments ?? [])
//                                                 .map((item) => DataRow(
//                                                       color:
//                                                           MaterialStateProperty
//                                                               .resolveWith<
//                                                                   Color?>(
//                                                         (Set<MaterialState>
//                                                             states) {
//                                                           if (states.contains(
//                                                               MaterialState
//                                                                   .hovered)) {
//                                                             return Colors.grey[
//                                                                 50]; // Light hover background
//                                                           }
//                                                           return null; // Use default value
//                                                         },
//                                                       ),
//                                                       cells: [
//                                                         DataCell(
//                                                           Container(
//                                                             padding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         12,
//                                                                     vertical:
//                                                                         4),
//                                                             decoration:
//                                                                 BoxDecoration(
//                                                               color: Colors
//                                                                   .cyan[100],
//                                                               borderRadius:
//                                                                   BorderRadius
//                                                                       .circular(
//                                                                           20),
//                                                             ),
//                                                             child: Text(
//                                                               item?.name
//                                                                       ?.toString() ??
//                                                                   '',
//                                                               style: TextStyle(
//                                                                 color: Colors
//                                                                     .cyan[800],
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         DataCell(
//                                                           Row(
//                                                             children: [
//                                                               Container(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .all(8),
//                                                                 decoration:
//                                                                     BoxDecoration(
//                                                                   color: Colors
//                                                                           .blue[
//                                                                       100],
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .circular(
//                                                                               8),
//                                                                 ),
//                                                                 child: Icon(
//                                                                     Icons
//                                                                         .calendar_today_outlined,
//                                                                     size: 20,
//                                                                     color: Colors
//                                                                             .blue[
//                                                                         600]),
//                                                               ),
//                                                               const SizedBox(
//                                                                   width: 16),
//                                                               Column(
//                                                                 crossAxisAlignment:
//                                                                     CrossAxisAlignment
//                                                                         .start,
//                                                                 mainAxisSize:
//                                                                     MainAxisSize
//                                                                         .min,
//                                                                 children: [
//                                                                   Text(
//                                                                     _formatDate(
//                                                                         item?.createdAt),
//                                                                     style:
//                                                                         TextStyle(
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w500,
//                                                                       color: Colors
//                                                                               .grey[
//                                                                           900],
//                                                                     ),
//                                                                   ),
//                                                                   Text(
//                                                                     _formatTime(
//                                                                         item?.createdAt),
//                                                                     style:
//                                                                         TextStyle(
//                                                                       fontSize:
//                                                                           12,
//                                                                       color: Colors
//                                                                               .grey[
//                                                                           500],
//                                                                     ),
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                         DataCell(
//                                                           Row(
//                                                             mainAxisSize:
//                                                                 MainAxisSize
//                                                                     .min,
//                                                             children: [
//                                                               IconButton(
//                                                                 icon: Container(
//                                                                   padding:
//                                                                       const EdgeInsets
//                                                                           .all(
//                                                                           4),
//                                                                   decoration:
//                                                                       BoxDecoration(
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                     color: Colors
//                                                                         .indigo[
//                                                                             100]
//                                                                         ?.withOpacity(
//                                                                             0.5),
//                                                                   ),
//                                                                   child:
//                                                                       const Icon(
//                                                                     Icons
//                                                                         .edit_outlined,
//                                                                     size: 20,
//                                                                     color: Colors
//                                                                         .indigo,
//                                                                   ),
//                                                                 ),
//                                                                 onPressed: () =>
//                                                                     Get.toNamed(
//                                                                         '/admin/departments/edit/${item.id}'),
//                                                               ),
//                                                               IconButton(
//                                                                 icon: Container(
//                                                                   padding:
//                                                                       const EdgeInsets
//                                                                           .all(
//                                                                           4),
//                                                                   decoration:
//                                                                       BoxDecoration(
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                     color: Colors
//                                                                         .red[
//                                                                             100]
//                                                                         ?.withOpacity(
//                                                                             0.5),
//                                                                   ),
//                                                                   child:
//                                                                       const Icon(
//                                                                     Icons
//                                                                         .delete_outlined,
//                                                                     size: 20,
//                                                                     color: Colors
//                                                                         .red,
//                                                                   ),
//                                                                 ),
//                                                                 onPressed: () =>
//                                                                     _showDeleteDialog(
//                                                                         item.id),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ))
//                                                 .toList(),
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text(
//                         'Showing 1 to 5 of 10 results',
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           SizedBox(
//                             height: 48,
//                             child: TextButton(
//                               onPressed: () {},
//                               style: TextButton.styleFrom(
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 16),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 backgroundColor: Colors.transparent,
//                               ),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(
//                                     colors: [
//                                       Color(0xFF0891B2), // cyan-600
//                                       Color(0xFF1D4ED8), // blue-700
//                                     ],
//                                     begin: Alignment.centerLeft,
//                                     end: Alignment.centerRight,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.1),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: const Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 16, vertical: 12),
//                                   child: Text(
//                                     'Previous',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           SizedBox(
//                             height: 48,
//                             child: TextButton(
//                               onPressed: () {},
//                               style: TextButton.styleFrom(
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 16),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 backgroundColor: Colors.transparent,
//                               ),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(
//                                     colors: [
//                                       Color(0xFF0891B2), // cyan-600
//                                       Color(0xFF1D4ED8), // blue-700
//                                     ],
//                                     begin: Alignment.centerLeft,
//                                     end: Alignment.centerRight,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.1),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: const Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 16, vertical: 12),
//                                   child: Text(
//                                     'Next',
//                                     style: TextStyle(color: Colors.white),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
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
///-old code 
// class AdminDepartmentsPage extends StatelessWidget {
//   const AdminDepartmentsPage({super.key});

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
//         ],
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

//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               label,
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ),
//           Expanded(
//             child: Text(value),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProfileRow(String label, String value) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 4),
//       child: ListTile(
//         title: Text(label),
//         subtitle: Text(value),
//       ),
//     );
//   }

//   Widget _buildStatCard(
//       String title, String value, IconData icon, Color color) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Icon(icon, size: 32, color: color),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text(title),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminDepartmentController());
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

//                     Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           SizedBox(
//                             height: 48, // Match search field height
//                             child: ElevatedButton.icon(
//                               onPressed: () =>
//                                   Get.toNamed('/admin/departments/create'),
//                               icon: const Icon(Icons.add),
//                               label: const Text('Create New'),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor:
//                                     Colors.cyan[700], // Cyan-700 background
//                                 foregroundColor:
//                                     Colors.white, // White text color
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8)),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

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
//                                                 columns: const [
//                                                   DataColumn(
//                                                       label: Text('Name',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Created At',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Actions')),
//                                                 ],
//                                                 rows:
//                                                     (controller.departments ??
//                                                             [])
//                                                         .map((item) => DataRow(
//                                                               cells: [
//                                                                 DataCell(Text(
//                                                                   (item?.name?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.name?.toString().substring(0, 15)}...'
//                                                                       : (item?.name
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.createdAt?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.createdAt?.toString().substring(0, 15)}...'
//                                                                       : (item?.createdAt
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     IconButton(
//                                                                       icon: const Icon(
//                                                                           Icons
//                                                                               .edit,
//                                                                           color:
//                                                                               Colors.green),
//                                                                       onPressed:
//                                                                           () =>
//                                                                               Get.toNamed('/admin/departments/edit/${item.id}'),
//                                                                     ),
//                                                                   ],
//                                                                 )),
//                                                               ],
//                                                             ))
//                                                         .toList(),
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
