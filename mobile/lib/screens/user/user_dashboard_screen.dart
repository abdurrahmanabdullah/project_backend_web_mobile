import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/user/user_dashboard_controller.dart';
import '../../app_layout.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {
  late final UserDashboardController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(UserDashboardController());
    controller.index();
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'active':
      case 'confirmed':
      case 'approved':
        return Colors.green;
      case 'pending':
      case 'waiting':
        return Colors.orange;
      case 'cancelled':
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        title: Text(label),
        subtitle: Text(value),
        leading: Icon(Icons.person, color: Colors.blue),
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  Widget _buildUserCard(String title, Widget content) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 12),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildUserActionButton(
      String label, IconData icon, VoidCallback onPressed,
      {Color? color}) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      isUser: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(),
            Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width > 800
                      ? 100 // More padding for large screens
                      : 20, // Default padding for smaller screens
                  vertical: 50,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'My Recent Attendances',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: SizedBox(
                        height: 450, // Ensures proper table fit
                        child: Card(
                          margin: const EdgeInsets.all(8),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 4,
                          child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Obx(() => controller.isLoading.value
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : LayoutBuilder(
                                      builder: (context, constraints) {
                                      return SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            minWidth: constraints
                                                .maxWidth, // Full width on large screens
                                            maxWidth: constraints
                                                .maxWidth, // Prevents overflow issues on small screens
                                          ),
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis
                                                .vertical, // Enables vertical scrolling
                                            child: DataTable(
                                              columnSpacing: 20,
                                              headingRowColor:
                                                  MaterialStateProperty.all(
                                                      Colors.cyan[700]),
                                              columns: [
                                                DataColumn(
                                                  label: Text(
                                                    'Date',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                                  ),
                                                ),
                                                DataColumn(
                                                  label: Text(
                                                    'Status',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                                  ),
                                                ),
                                                DataColumn(
                                                  label: Text(
                                                    'Check In Time',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                                  ),
                                                ),
                                                DataColumn(
                                                  label: Text(
                                                    'Check Out Time',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                                  ),
                                                ),
                                              ],
                                              // FIXED: Use EXACT same pattern as your working generateAdminView
                                              rows: (controller
                                                          .myRecentAttendances ??
                                                      [])
                                                  .map((item) => DataRow(
                                                        cells: [
                                                          DataCell(Text(
                                                            (item?.date?.toString() ??
                                                                            '')
                                                                        .length >
                                                                    15
                                                                ? '${item?.date?.toString().substring(0, 15)}...'
                                                                : (item?.date
                                                                        ?.toString() ??
                                                                    ''),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          )),
                                                          DataCell(Text(
                                                            (item?.status?.toString() ??
                                                                            '')
                                                                        .length >
                                                                    15
                                                                ? '${item?.status?.toString().substring(0, 15)}...'
                                                                : (item?.status
                                                                        ?.toString() ??
                                                                    ''),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          )),
                                                          DataCell(Text(
                                                            (item?.checkInTime?.toString() ??
                                                                            '')
                                                                        .length >
                                                                    15
                                                                ? '${item?.checkInTime?.toString().substring(0, 15)}...'
                                                                : (item?.checkInTime
                                                                        ?.toString() ??
                                                                    ''),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          )),
                                                          DataCell(Text(
                                                            (item?.checkOutTime?.toString() ??
                                                                            '')
                                                                        .length >
                                                                    15
                                                                ? '${item?.checkOutTime?.toString().substring(0, 15)}...'
                                                                : (item?.checkOutTime
                                                                        ?.toString() ??
                                                                    ''),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          )),
                                                        ],
                                                      ))
                                                  .toList(),
                                            ),
                                          ),
                                        ),
                                      );
                                    }))),
                        ),
                      ),
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
