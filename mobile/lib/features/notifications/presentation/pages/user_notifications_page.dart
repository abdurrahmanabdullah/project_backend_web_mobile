import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/notifications/presentation/bloc/user_notification_controller.dart';

class UserNotificationsPage extends StatefulWidget {
  const UserNotificationsPage({super.key});

  @override
  State<UserNotificationsPage> createState() => _UserNotificationsScreenState();
}

class _UserNotificationsScreenState extends State<UserNotificationsPage> {
  late final UserNotificationController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(UserNotificationController());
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
                                  Get.toNamed('/admin/notifications/create'),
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
                                                      label: Text(
                                                          'Late Application Id',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Title',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Message',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Type',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Is Read',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  DataColumn(
                                                      label: Text('Created At',
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white))),
                                                  const DataColumn(
                                                      label: Text('Actions')),
                                                ],
                                                rows:
                                                    (controller.notifications ??
                                                            [])
                                                        .map((item) => DataRow(
                                                              cells: [
                                                                DataCell(Text(
                                                                  (item?.lateApplicationId?.toString() ?? '')
                                                                              .length >
                                                                          15
                                                                      ? '${item?.lateApplicationId?.toString().substring(0, 15)}...'
                                                                      : (item?.lateApplicationId
                                                                              ?.toString() ??
                                                                          ''),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                )),
                                                                DataCell(Text(
                                                                  (item?.title?.toString() ?? '')
                                                                              .length >
                                                                          15
                                                                      ? '${item?.title?.toString().substring(0, 15)}...'
                                                                      : (item?.title
                                                                              ?.toString() ??
                                                                          ''),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                )),
                                                                DataCell(Text(
                                                                  (item?.message?.toString() ?? '')
                                                                              .length >
                                                                          15
                                                                      ? '${item?.message?.toString().substring(0, 15)}...'
                                                                      : (item?.message
                                                                              ?.toString() ??
                                                                          ''),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                )),
                                                                DataCell(Text(
                                                                  (item?.type?.toString() ?? '')
                                                                              .length >
                                                                          15
                                                                      ? '${item?.type?.toString().substring(0, 15)}...'
                                                                      : (item?.type
                                                                              ?.toString() ??
                                                                          ''),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                )),
                                                                DataCell(Text(
                                                                  (item?.isRead?.toString() ?? '')
                                                                              .length >
                                                                          15
                                                                      ? '${item?.isRead?.toString().substring(0, 15)}...'
                                                                      : (item?.isRead
                                                                              ?.toString() ??
                                                                          ''),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                )),
                                                                DataCell(Text(
                                                                  (item?.createdAt?.toString() ?? '')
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
                                                                DataCell(Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    IconButton(
                                                                      icon: const Icon(
                                                                          Icons
                                                                              .edit,
                                                                          color:
                                                                              Colors.green),
                                                                      onPressed:
                                                                          () =>
                                                                              Get.toNamed('/admin/notifications/edit/${item.id}'),
                                                                    ),
                                                                    IconButton(
                                                                      icon: const Icon(
                                                                          Icons
                                                                              .delete,
                                                                          color:
                                                                              Colors.red),
                                                                      onPressed:
                                                                          () =>
                                                                              (item!.id),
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
