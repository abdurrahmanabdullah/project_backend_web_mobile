import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/admin/admin_late_application_controller.dart';
import '../../app_layout.dart';

class AdminLateApplicationsScreen extends StatefulWidget {
  const AdminLateApplicationsScreen({super.key});

  @override
  State<AdminLateApplicationsScreen> createState() =>
      _AdminLateApplicationsScreenState();
}

class _AdminLateApplicationsScreenState
    extends State<AdminLateApplicationsScreen> {
  late final AdminLateApplicationController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AdminLateApplicationController());
    controller.index();
  }

  void _showDeleteDialog(String id) async {
    await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text(
            'Are you sure you want to delete this item? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            onPressed: () async {
              try {
                controller.isLoading.value = true;
                await controller.delete(id);
                Get.back(result: true);
                Get.snackbar(
                  'Success',
                  'Item deleted successfully',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
                await controller.index();
              } catch (e) {
                Get.snackbar(
                  'Error',
                  'Failed to delete item: ${e.toString()}',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              } finally {
                controller.isLoading.value = false;
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
      barrierDismissible: false,
    );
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
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 1,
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

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width > 800
                      ? 100 // More padding for large screens
                      : 20, // Default padding for smaller screens
                  vertical: 50,
                ),
                child: Column(
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        bool isMobile = constraints.maxWidth <
                            600; // Check if it's a small screen

                        return Align(
                          alignment: Alignment
                              .centerLeft, // Prevents full-width expansion
                          child: Padding(
                            padding: const EdgeInsets.all(0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize
                                  .min, // Ensures Row only takes necessary space
                              children: [
                                Container(
                                  width: isMobile
                                      ? constraints.maxWidth - 105
                                      : 300, // ✅ 300px on large screens
                                  height: 48, // Ensure same height as button
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'Search...',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            color: Colors.grey),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 14),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                    width: 8), // Space between search & button
                                SizedBox(
                                  height: 48, // Match height with search field
                                  child: ElevatedButton(
                                    onPressed: () => (),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors
                                          .cyan[700], // Cyan-700 button color
                                      foregroundColor:
                                          Colors.white, // White text color
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                    ),
                                    child: const Text('Search'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20), // Space below search bar

                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            height: 48, // Match search field height
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  Get.toNamed('/admin/lateApplications/create'),
                              icon: const Icon(Icons.add),
                              label: const Text('Create New'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    Colors.cyan[700], // Cyan-700 background
                                foregroundColor:
                                    Colors.white, // White text color
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                        height: 450,
                        child: Card(
                            margin: const EdgeInsets.all(8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 4,
                            child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Obx(() => controller.isLoading.value
                                    ? const Center(
                                        child: CircularProgressIndicator())
                                    : LayoutBuilder(
                                        builder: (context, constraints) {
                                        return SingleChildScrollView(
                                          scrollDirection: Axis
                                              .horizontal, // Horizontal scrolling enabled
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
                                                      label: Text('User Id',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Date',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Reason',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Status Id',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Created At',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Updated At',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  const DataColumn(
                                                      label: Text('Actions')),
                                                ],
                                                rows: (controller
                                                            .lateApplications ??
                                                        [])
                                                    .map((item) => DataRow(
                                                          cells: [
                                                            DataCell(Text(
                                                              (item?.userId?.toString() ??
                                                                              '')
                                                                          .length >
                                                                      15
                                                                  ? '${item?.userId?.toString().substring(0, 15)}...'
                                                                  : (item?.userId
                                                                          ?.toString() ??
                                                                      ''),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            )),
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
                                                              (item?.reason?.toString() ??
                                                                              '')
                                                                          .length >
                                                                      15
                                                                  ? '${item?.reason?.toString().substring(0, 15)}...'
                                                                  : (item?.reason
                                                                          ?.toString() ??
                                                                      ''),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            )),
                                                            DataCell(Text(
                                                              (item?.statusId?.toString() ??
                                                                              '')
                                                                          .length >
                                                                      15
                                                                  ? '${item?.statusId?.toString().substring(0, 15)}...'
                                                                  : (item?.statusId
                                                                          ?.toString() ??
                                                                      ''),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            )),
                                                            DataCell(Text(
                                                              (item?.createdAt?.toString() ??
                                                                              '')
                                                                          .length >
                                                                      15
                                                                  ? '${item?.createdAt?.toString().substring(0, 15)}...'
                                                                  : (item?.createdAt
                                                                          ?.toString() ??
                                                                      ''),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            )),
                                                            DataCell(Text(
                                                              (item?.updatedAt?.toString() ??
                                                                              '')
                                                                          .length >
                                                                      15
                                                                  ? '${item?.updatedAt?.toString().substring(0, 15)}...'
                                                                  : (item?.updatedAt
                                                                          ?.toString() ??
                                                                      ''),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            )),
                                                            DataCell(Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                IconButton(
                                                                  icon: const Icon(
                                                                      Icons
                                                                          .edit,
                                                                      color: Colors
                                                                          .green),
                                                                  onPressed: () =>
                                                                      Get.toNamed(
                                                                          '/admin/lateApplications/edit/${item.id}'),
                                                                ),
                                                                IconButton(
                                                                  icon: const Icon(
                                                                      Icons
                                                                          .delete,
                                                                      color: Colors
                                                                          .red),
                                                                  onPressed: () =>
                                                                      _showDeleteDialog(
                                                                          item!
                                                                              .id),
                                                                ),
                                                              ],
                                                            )),
                                                          ],
                                                        ))
                                                    .toList(),
                                              ),
                                            ),
                                          ),
                                        );
                                      }))))),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
