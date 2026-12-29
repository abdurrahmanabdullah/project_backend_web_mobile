import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/percent_indicator.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/dashboard/presentation/bloc/dashboard_controller.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color hoverColor = isDark
        ? Colors.blue[900]!.withOpacity(0.5)
        : Colors.blue[100]!.withOpacity(0.5);
    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color iconColor = isDark ? Colors.white70 : Colors.black54;
    final controller = Get.put(DashboardController());

    controller.index();

    return 
    
    AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width > 800 ? 20 : 20,
                vertical: 10,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  bool isWideScreen = constraints.maxWidth > 800;

                  return isWideScreen
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Stats Cards
                            Expanded(
                              flex: 4,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildStatCard(
                                          context: context,
                                          isDark: isDark,
                                          title: 'ToTAL EMPLOYEES',
                                          value: '1',
                                          icon: Icons.groups,
                                          color: Colors.green,
                                          // percentage: 'Pending',
                                          // percentageText: 'Approval needed',
                                          // percentageColor: Colors.orange,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: _buildStatCard(
                                          context: context,
                                          isDark: isDark,
                                          title: 'TOTAL APPLICATIONS',
                                          value: '10',
                                          icon: Icons.description,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildStatCard(
                                          context: context,
                                          isDark: isDark,
                                          title: 'Cancelled Applications',
                                          value: '2',
                                          icon: Icons.cancel,
                                          color:
                                              Colors.grey, // Matches slate-500
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: _buildStatCard(
                                          context: context,
                                          isDark: isDark,
                                          title: 'PRESENT RATE',
                                          value: '50%',
                                          icon: Icons.bar_chart,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildStatCard(
                                          context: context,
                                          isDark: isDark,
                                          title: 'PENDING APPLICATIONS',
                                          value: '2',
                                          icon: Icons.pending_actions,
                                          color: Colors.orange,
                                          // percentage: 'Pending',
                                          // percentageText: 'Approval needed',
                                          // percentageColor: Colors.orange,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: _buildStatCard(
                                          context: context,
                                          isDark: isDark,
                                          title: 'REJECTED APPLICATIONS',
                                          value: '1',
                                          icon: Icons.highlight_off,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 16),

                            // Attendance Circular Chart
                            Expanded(
                              flex: 2,
                              child: _buildAttendanceCard(context, isDark),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.center, // Center horizontally
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: _buildStatCard(
                                context: context,
                                isDark: isDark,
                                title: 'TOTAL ATTENDANCES',
                                value: '4',
                                icon: Icons.check_circle,
                                color: Colors.blue,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: _buildStatCard(
                                context: context,
                                isDark: isDark,
                                title: 'PRESENT RATE',
                                value: '50%',
                                icon: Icons.bar_chart,
                                color: Colors.green,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: _buildStatCard(
                                context: context,
                                isDark: isDark,
                                title: 'PENDING APPLICATIONS',
                                value: '1',
                                icon: Icons.pending_actions,
                                color: Colors.orange,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: _buildStatCard(
                                context: context,
                                isDark: isDark,
                                title: 'REJECTED APPLICATIONS',
                                value: '1',
                                icon: Icons.highlight_off,
                                color: Colors.purple,
                              ),
                            ),
                            const SizedBox(height: 16),

                            SizedBox(
                              width: double.infinity,
                              child: _buildStatCard(
                                context: context,
                                isDark: isDark,
                                title: 'Cancelled Applications',
                                value: '2',
                                icon: Icons.cancel,
                                color: Colors.grey, // Matches slate-500
                              ),
                            ),

                            // Attendance Chart under cards
                            _buildAttendanceCard(context, isDark),
                          ],
                        );
                },
              ),
            ),

          
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with background color
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF0C1C30)
                          : const Color(0xFFEEFAFF),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Recent Applications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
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
                                  headingRowColor: MaterialStateProperty.all(
                                    isDark
                                        ? const Color(0xFF374151)
                                        : Colors.grey[200]!,
                                  ),
                                  headingTextStyle: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                  dataRowColor:
                                      MaterialStateProperty.resolveWith<Color?>(
                                    (Set<MaterialState> states) {
                                      if (states
                                          .contains(MaterialState.hovered)) {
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
                                  bottomLeft: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                                child: Theme(
                                  data: Theme.of(context).copyWith(
                                    dataTableTheme: DataTableThemeData(
                                      headingRowColor: MaterialStateProperty
                                          .resolveWith<Color?>(
                                        (Set<MaterialState> states) {
                                          return isDark
                                              ? const Color(0xFF374151)
                                              : const Color(0xFF1D4ED8);
                                        },
                                      ),
                                      headingTextStyle: const TextStyle(
                                        color: Colors.white,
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
                                  child: DataTable(
                                    showCheckboxColumn: false,
                                    columnSpacing: 0,
                                    horizontalMargin: 0,
                                    columns: [
                                      DataColumn(
                                        label: Container(
                                          width: 120,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.date_range_outlined,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                'DATE',
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Container(
                                          width: 200,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.receipt,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 8),
                                              Text('REASON',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.normal)),
                                            ],
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.info_outline,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 8),
                                              Text('STATUS',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.normal)),
                                            ],
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Container(
                                          width: 120,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.settings_outlined,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 8),
                                              Text('ACTIONS',
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.normal)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                    rows: [
                                      // Row 1
                                      _buildDataRow(
                                        isDark: isDark,
                                        date: '2023-06-15',
                                        reason: 'Doctor appointment',
                                        status: 'Approved',
                                      ),
                                      // Row 2
                                      _buildDataRow(
                                        isDark: isDark,
                                        date: '2023-06-16',
                                        reason: 'Family emergency',
                                        status: 'Pending',
                                      ),
                                      // Row 3
                                      _buildDataRow(
                                        isDark: isDark,
                                        date: '2023-06-17',
                                        reason: 'Personal leave',
                                        status: 'Approved',
                                      ),
                                      // Row 4
                                      _buildDataRow(
                                        isDark: isDark,
                                        date: '2023-06-18',
                                        reason: 'Vacation',
                                        status: 'Rejected',
                                      ),
                                      // Row 5
                                      _buildDataRow(
                                        isDark: isDark,
                                        date: '2023-06-19',
                                        reason: 'Sick leave',
                                        status: 'Cancelled',
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Pending Applications Table
            // Padding(
            //     padding: EdgeInsets.symmetric(
            //       horizontal: MediaQuery.of(context).size.width > 800 ? 40 : 20,
            //       vertical: 20,
            //     ),
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         const Padding(
            //           padding: EdgeInsets.all(20),
            //           child: Text(
            //             'Pending Applications',
            //             style: TextStyle(
            //                 fontSize: 18, fontWeight: FontWeight.w500),
            //           ),
            //         ),
            //         Padding(
            //             padding: const EdgeInsets.all(20.0),
            //             child: SizedBox(
            //                 height: 450, // Ensures proper table fit
            //                 child: Card(
            //                     margin: const EdgeInsets.all(8),
            //                     shape: RoundedRectangleBorder(
            //                         borderRadius: BorderRadius.circular(12)),
            //                     elevation: 4,
            //                     child: Padding(
            //                         padding: const EdgeInsets.all(12.0),
            //                         child: Obx(() => controller.isLoading.value
            //                             ? const Center(
            //                                 child: CircularProgressIndicator())
            //                             : LayoutBuilder(
            //                                 builder: (context, constraints) {
            //                                 return SingleChildScrollView(
            //                                     scrollDirection:
            //                                         Axis.horizontal,
            //                                     child: ConstrainedBox(
            //                                       constraints: BoxConstraints(
            //                                         minWidth: constraints
            //                                             .maxWidth, // Full width on large screens
            //                                         maxWidth: constraints
            //                                             .maxWidth, // Prevents overflow issues on small screens
            //                                       ),
            //                                       child: SingleChildScrollView(
            //                                         scrollDirection: Axis
            //                                             .vertical, // Enables vertical scrolling

            //                                         child: DataTable(
            //                                           columnSpacing: 20,
            //                                           headingRowColor:
            //                                               MaterialStateProperty
            //                                                   .all(Colors
            //                                                       .cyan[700]),
            //                                           columns: const [
            //                                             DataColumn(
            //                                               label: Text(
            //                                                 'Date',
            //                                                 style: TextStyle(
            //                                                     fontWeight:
            //                                                         FontWeight
            //                                                             .bold),
            //                                               ),
            //                                             ),
            //                                             DataColumn(
            //                                               label: Text(
            //                                                 'Reason',
            //                                                 style: TextStyle(
            //                                                     fontWeight:
            //                                                         FontWeight
            //                                                             .bold),
            //                                               ),
            //                                             ),
            //                                             DataColumn(
            //                                               label: Text(
            //                                                 'Status Id',
            //                                                 style: TextStyle(
            //                                                     fontWeight:
            //                                                         FontWeight
            //                                                             .bold),
            //                                               ),
            //                                             ),
            //                                             DataColumn(
            //                                               label: Text(
            //                                                 'User Id',
            //                                                 style: TextStyle(
            //                                                     fontWeight:
            //                                                         FontWeight
            //                                                             .bold),
            //                                               ),
            //                                             ),
            //                                           ],
            //                                           rows: [
            //                                             for (var item in controller
            //                                                 .pendingApplications)
            //                                               DataRow(
            //                                                 cells: [
            //                                                   DataCell(
            //                                                     Text(
            //                                                         item!.date),
            //                                                   ),
            //                                                   DataCell(
            //                                                     Text(item!
            //                                                         .reason),
            //                                                   ),
            //                                                   DataCell(
            //                                                     Text(item!
            //                                                         .statusId),
            //                                                   ),
            //                                                   DataCell(
            //                                                     Text(item!
            //                                                         .userId),
            //                                                   ),
            //                                                 ],
            //                                               ),
            //                                           ],
            //                                         ),
            //                                       ),
            //                                     ));
            //                               }))))))
            //       ],
            //     )),
          ],
        ),
      ),
    );
  }

  DataRow _buildDataRow({
    required bool isDark,
    required String date,
    required String reason,
    required String status,
  }) {
    Color statusColor;
    Color textColor;

    switch (status) {
      case 'Approved':
        statusColor = isDark ? const Color(0xFF164E63) : Colors.green[100]!;
        textColor = isDark ? Colors.white : Colors.black;
        break;
      case 'Pending':
        statusColor = isDark ? const Color(0xFF713F12) : Colors.yellow[100]!;
        textColor = isDark ? Colors.white : Colors.black;
        break;
      case 'Rejected':
        statusColor = isDark ? const Color(0xFF5B1FA6) : Colors.purple[100]!;
        textColor = isDark ? Colors.white : Colors.black;
        break;
      case 'Cancelled':
        statusColor = isDark ? const Color(0xFF374151) : Colors.grey[300]!;
        textColor = isDark ? Colors.white : Colors.black;
        break;
      default:
        statusColor = Colors.grey;
        textColor = Colors.black;
    }

    return DataRow(
      onSelectChanged: (_) {},
      cells: [
        DataCell(
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.blue[900] : Colors.blue[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.calendar_today_outlined,
                      size: 20,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      date,
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.blue[800],
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        DataCell(
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              padding: const EdgeInsets.only(left: 16.0),
              child: Tooltip(
                message: reason,
                child: Text(
                  reason,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ),
        DataCell(
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              padding: const EdgeInsets.only(left: 16.0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ),
        DataCell(
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: SizedBox(
                width: 120,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.indigo[100],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: Colors.indigo[600],
                        ),
                      ),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.delete_outlined,
                          size: 16,
                          color: Colors.red[600],
                        ),
                      ),
                      onPressed: () {},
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

  Widget _buildStatCard({
    required BuildContext context,
    required bool isDark,
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border(
          left: BorderSide(
            color: color,
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.grey[600],
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: color, // 👈 changed from grey to match icon color
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.8), color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildStatCard({
  //   required BuildContext context,
  //   required bool isDark,
  //   required String title,
  //   required String value,
  //   required IconData icon,
  //   required Color color,
  //   required String percentage,
  //   required String percentageText,
  //   required Color percentageColor,
  // }) {
  //   return SizedBox(
  //     width: 180,
  //     height: 180,
  //     child: Card(
  //       elevation: 4,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(16),
  //         side: BorderSide(
  //           color: color.withOpacity(0.2),
  //           width: 1,
  //         ),
  //       ),
  //       color: isDark ? const Color(0xFF0D1C30) : Colors.white,
  //       child: Padding(
  //         padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               title,
  //               style: TextStyle(
  //                 fontSize: 12,
  //                 fontWeight: FontWeight.bold,
  //                 color: isDark ? Colors.grey[300] : Colors.grey[600],
  //               ),
  //             ),
  //             const SizedBox(height: 8),
  //             Text(
  //               value,
  //               style: TextStyle(
  //                 fontSize: 24,
  //                 fontWeight: FontWeight.bold,
  //                 color: color,
  //               ),
  //             ),
  //             const SizedBox(height: 8),
  //             Row(
  //               children: [
  //                 Icon(
  //                   percentageColor == Colors.green
  //                       ? Icons.arrow_upward
  //                       : percentageColor == Colors.red
  //                           ? Icons.arrow_downward
  //                           : Icons.warning,
  //                   color: percentageColor,
  //                   size: 16,
  //                 ),
  //                 const SizedBox(width: 4),
  //                 Text(
  //                   percentage,
  //                   style: TextStyle(
  //                     color: percentageColor,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //                 const SizedBox(width: 4),
  //                 Text(
  //                   percentageText,
  //                   style: TextStyle(
  //                     color: isDark ? Colors.grey[400] : Colors.grey[600],
  //                     fontSize: 10,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildAttendanceStat({
    required BuildContext context,
    required String label,
    required String value,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: isDark ? Colors.grey[300] : Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceCard(BuildContext context, bool isDark) {
    // Static data
    final totalApplications = 120;
    final approvedApplications = 65;
    final pendingApplications = 30;
    final rejectedApplications = 15;
    final cancelledApplications = 10;

    // Calculate percentages
    final approvedPercent =
        (approvedApplications / totalApplications * 100).round();
    final pendingPercent =
        (pendingApplications / totalApplications * 100).round();
    final rejectedPercent =
        (rejectedApplications / totalApplications * 100).round();
    final cancelledPercent =
        (cancelledApplications / totalApplications * 100).round();

    return SizedBox(
      height: 400,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: isDark ? const Color(0xFF0D1C30) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Applications',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.grey[800],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'View Stats',
                      style: TextStyle(
                        color: Colors.blue[500],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Main Content Row
              Row(
                children: [
                  // Stats Column
                  Expanded(
                    child: Column(
                      children: [
                        _buildApplicationStat(
                          context: context,
                          isDark: isDark,
                          label: 'Approved',
                          value: approvedApplications.toString(),
                          color: Colors.green,
                          percent: approvedPercent,
                        ),
                        const SizedBox(height: 12),
                        _buildApplicationStat(
                          context: context,
                          isDark: isDark,
                          label: 'Pending',
                          value: pendingApplications.toString(),
                          color: Colors.yellow[700]!,
                          percent: pendingPercent,
                        ),
                        const SizedBox(height: 12),
                        _buildApplicationStat(
                          context: context,
                          isDark: isDark,
                          label: 'Rejected',
                          value: rejectedApplications.toString(),
                          color: Colors.purple,
                          percent: rejectedPercent,
                        ),
                        const SizedBox(height: 12),
                        _buildApplicationStat(
                          context: context,
                          isDark: isDark,
                          label: 'Cancelled',
                          value: cancelledApplications.toString(),
                          color: Colors.grey,
                          percent: cancelledPercent,
                        ),
                      ],
                    ),
                  ),

                  // Donut Chart
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularPercentIndicator(
                      radius: 60.0,
                      lineWidth: 10.0,
                      percent: approvedApplications / totalApplications,
                      center: Text(
                        '$approvedPercent%',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      progressColor: Colors.green,
                      backgroundColor:
                          isDark ? Colors.grey[800]! : Colors.grey[300]!,
                      circularStrokeCap: CircularStrokeCap.round,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 45),

              // Progress Bars
              _buildProgressBar(
                label: 'Approved',
                percent: approvedPercent,
                color: Colors.green,
                isDark: isDark,
              ),
              const SizedBox(height: 8),
              _buildProgressBar(
                label: 'Pending',
                percent: pendingPercent,
                color: Colors.yellow[700]!,
                isDark: isDark,
              ),
              const SizedBox(height: 8),
              _buildProgressBar(
                label: 'Rejected',
                percent: rejectedPercent,
                color: Colors.purple,
                isDark: isDark,
              ),
              const SizedBox(height: 8),
              _buildProgressBar(
                label: 'Cancelled',
                percent: cancelledPercent,
                color: Colors.grey,
                isDark: isDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApplicationStat({
    required BuildContext context,
    required bool isDark,
    required String label,
    required String value,
    required Color color,
    required int percent,
  }) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.grey[800],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar({
    required String label,
    required int percent,
    required Color color,
    required bool isDark,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.grey[800],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              color: isDark ? Colors.grey[700] : Colors.grey[200],
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percent / 100,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: color,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$percent%',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.grey[800],
          ),
        ),
      ],
    );
  }
}
///--------old code 
// class AdminDashboardPage extends StatelessWidget {
//   const AdminDashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(DashboardController());
//     controller.index();

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(),
//             Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: MediaQuery.of(context).size.width > 800
//                       ? 100 // More padding for large screens
//                       : 20, // Default padding for smaller screens
//                   vertical: 50,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.all(20),
//                       child: Text(
//                         'Recent Attendances',
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: SizedBox(
//                             height: 450, // Ensures proper table fit
//                             child: Card(
//                                 margin: const EdgeInsets.all(8),
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12)),
//                                 elevation: 4,
//                                 child: Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Obx(() => controller.isLoading.value
//                                         ? const Center(
//                                             child: CircularProgressIndicator())
//                                         : LayoutBuilder(
//                                             builder: (context, constraints) {
//                                             return SingleChildScrollView(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 child: ConstrainedBox(
//                                                   constraints: BoxConstraints(
//                                                     minWidth: constraints
//                                                         .maxWidth, // Full width on large screens
//                                                     maxWidth: constraints
//                                                         .maxWidth, // Prevents overflow issues on small screens
//                                                   ),
//                                                   child: SingleChildScrollView(
//                                                     scrollDirection: Axis
//                                                         .vertical, // Enables vertical scrolling

//                                                     child: DataTable(
//                                                       columnSpacing: 20,
//                                                       headingRowColor:
//                                                           MaterialStateProperty
//                                                               .all(Colors
//                                                                   .cyan[700]),
//                                                       columns: const [
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Date',
//                                                             style: TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Status',
//                                                             style: TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Check In Time',
//                                                             style: TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Check Out Time',
//                                                             style: TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'User Id',
//                                                             style: TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                       rows: [
//                                                         for (var item in controller
//                                                             .recentAttendances)
//                                                           DataRow(
//                                                             cells: [
//                                                               DataCell(
//                                                                 Text(
//                                                                     item!.date),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .status),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .checkInTime!),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .checkOutTime!),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .userId),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ));
//                                           }))))))
//                   ],
//                 )),
//             Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: MediaQuery.of(context).size.width > 800
//                       ? 100 // More padding for large screens
//                       : 20, // Default padding for smaller screens
//                   vertical: 50,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(20),
//                       child: Text(
//                         'Pending Applications',
//                         style: const TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: SizedBox(
//                             height: 450, // Ensures proper table fit
//                             child: Card(
//                                 margin: const EdgeInsets.all(8),
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12)),
//                                 elevation: 4,
//                                 child: Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Obx(() => controller.isLoading.value
//                                         ? const Center(
//                                             child: CircularProgressIndicator())
//                                         : LayoutBuilder(
//                                             builder: (context, constraints) {
//                                             return SingleChildScrollView(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 child: ConstrainedBox(
//                                                   constraints: BoxConstraints(
//                                                     minWidth: constraints
//                                                         .maxWidth, // Full width on large screens
//                                                     maxWidth: constraints
//                                                         .maxWidth, // Prevents overflow issues on small screens
//                                                   ),
//                                                   child: SingleChildScrollView(
//                                                     scrollDirection: Axis
//                                                         .vertical, // Enables vertical scrolling

//                                                     child: DataTable(
//                                                       columnSpacing: 20,
//                                                       headingRowColor:
//                                                           MaterialStateProperty
//                                                               .all(Colors
//                                                                   .cyan[700]),
//                                                       columns: [
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Date',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Reason',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Status Id',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'User Id',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                       rows: [
//                                                         for (var item in controller
//                                                             .pendingApplications)
//                                                           DataRow(
//                                                             cells: [
//                                                               DataCell(
//                                                                 Text(
//                                                                     item!.date),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .reason),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .statusId),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .userId),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ));
//                                           }))))))
//                   ],
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }
////------------old code
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:get/get.dart';
// import '../../controllers/admin/dashboard_controller.dart';
// import '../../app_layout.dart';

// class AdminDashboardPage extends StatelessWidget {
//   const AdminDashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(DashboardController());
//     controller.index();

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(),
//             Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: MediaQuery.of(context).size.width > 800
//                       ? 100 // More padding for large screens
//                       : 20, // Default padding for smaller screens
//                   vertical: 50,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.all(20),
//                       child: Text(
//                         'Recent Attendances',
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: SizedBox(
//                             height: 450, // Ensures proper table fit
//                             child: Card(
//                                 margin: const EdgeInsets.all(8),
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12)),
//                                 elevation: 4,
//                                 child: Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Obx(() => controller.isLoading.value
//                                         ? const Center(
//                                             child: CircularProgressIndicator())
//                                         : LayoutBuilder(
//                                             builder: (context, constraints) {
//                                             return SingleChildScrollView(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 child: ConstrainedBox(
//                                                   constraints: BoxConstraints(
//                                                     minWidth: constraints
//                                                         .maxWidth, // Full width on large screens
//                                                     maxWidth: constraints
//                                                         .maxWidth, // Prevents overflow issues on small screens
//                                                   ),
//                                                   child: SingleChildScrollView(
//                                                     scrollDirection: Axis
//                                                         .vertical, // Enables vertical scrolling

//                                                     child: DataTable(
//                                                       columnSpacing: 20,
//                                                       headingRowColor:
//                                                           MaterialStateProperty
//                                                               .all(Colors
//                                                                   .cyan[700]),
//                                                       columns: [
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Date',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Status',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Check In Time',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Check Out Time',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'User Id',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                       rows: [
//                                                         for (var item in controller
//                                                             .recentAttendances)
//                                                           DataRow(
//                                                             cells: [
//                                                               DataCell(
//                                                                 Text(
//                                                                     item!.date),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .status),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .checkInTime!),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .checkOutTime!),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .userId),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ));
//                                           }))))))
//                   ],
//                 )),
//             Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: MediaQuery.of(context).size.width > 800
//                       ? 100 // More padding for large screens
//                       : 20, // Default padding for smaller screens
//                   vertical: 50,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(20),
//                       child: Text(
//                         'Pending Applications',
//                         style: const TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: SizedBox(
//                             height: 450, // Ensures proper table fit
//                             child: Card(
//                                 margin: const EdgeInsets.all(8),
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12)),
//                                 elevation: 4,
//                                 child: Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Obx(() => controller.isLoading.value
//                                         ? const Center(
//                                             child: CircularProgressIndicator())
//                                         : LayoutBuilder(
//                                             builder: (context, constraints) {
//                                             return SingleChildScrollView(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 child: ConstrainedBox(
//                                                   constraints: BoxConstraints(
//                                                     minWidth: constraints
//                                                         .maxWidth, // Full width on large screens
//                                                     maxWidth: constraints
//                                                         .maxWidth, // Prevents overflow issues on small screens
//                                                   ),
//                                                   child: SingleChildScrollView(
//                                                     scrollDirection: Axis
//                                                         .vertical, // Enables vertical scrolling

//                                                     child: DataTable(
//                                                       columnSpacing: 20,
//                                                       headingRowColor:
//                                                           MaterialStateProperty
//                                                               .all(Colors
//                                                                   .cyan[700]),
//                                                       columns: [
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Date',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Reason',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'Status Id',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                         DataColumn(
//                                                           label: Text(
//                                                             'User Id',
//                                                             style: const TextStyle(
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                       rows: [
//                                                         for (var item in controller
//                                                             .pendingApplications)
//                                                           DataRow(
//                                                             cells: [
//                                                               DataCell(
//                                                                 Text(
//                                                                     item!.date),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .reason),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .statusId),
//                                                               ),
//                                                               DataCell(
//                                                                 Text(item!
//                                                                     .userId),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ));
//                                           }))))))
//                   ],
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }
