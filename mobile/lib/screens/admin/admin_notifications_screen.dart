import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/admin/admin_notification_controller.dart';
import '../../app_layout.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/admin/admin_notification_controller.dart';
import '../../app_layout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminNotificationsScreen extends StatelessWidget {
  const AdminNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
        AdminNotificationController()); // ❗ Only Get.put — index() moved to onInit

    return AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width > 800 ? 100 : 20,
                vertical: 50,
              ),
              child: Column(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isMobile = constraints.maxWidth < 600;

                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width:
                                    isMobile ? constraints.maxWidth - 105 : 300,
                                height: 48,
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Search...',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide:
                                          const BorderSide(color: Colors.grey),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 14),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: () {}, // implement if needed
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.cyan[700],
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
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
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: () =>
                                Get.toNamed('/admin/notifications/create'),
                            icon: const Icon(Icons.add),
                            label: const Text('Create New'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.cyan[700],
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 450,
                    child: Card(
                      margin: const EdgeInsets.all(8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Obx(() {
                          if (controller.isLoading.value) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }

                          if (controller.notifications.isEmpty) {
                            return const Center(
                                child: Text('No notifications found.'));
                          }

                          return LayoutBuilder(
                            builder: (context, constraints) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                      minWidth: constraints.maxWidth),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: DataTable(
                                      columnSpacing: 20,
                                      headingRowColor:
                                          MaterialStateProperty.all(
                                              Colors.cyan[700]),
                                      columns: const [
                                        DataColumn(
                                            label: Text('User Id',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(
                                            label: Text('Late App Id',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(
                                            label: Text('Title',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(
                                            label: Text('Message',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(
                                            label: Text('Type',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(
                                            label: Text('Is Read',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(
                                            label: Text('Created At',
                                                style: TextStyle(
                                                    color: Colors.white))),
                                        DataColumn(label: Text('Actions')),
                                      ],
                                      rows:
                                          controller.notifications.map((item) {
                                        return DataRow(
                                          cells: [
                                            DataCell(Text(
                                                item.userId?.toString() ?? '')),
                                            DataCell(Text(item.lateApplicationId
                                                    ?.toString() ??
                                                '')),
                                            DataCell(Text(item.title ?? '')),
                                            DataCell(Text(item.message ?? '')),
                                            DataCell(Text(item.type ?? '')),
                                            DataCell(
                                                Text(item.isRead.toString())),
                                            DataCell(Text(
                                                item.createdAt?.toString() ??
                                                    '')),
                                            DataCell(Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  icon: const Icon(Icons.edit,
                                                      color: Colors.green),
                                                  onPressed: () => Get.toNamed(
                                                      '/admin/notifications/edit/${item.id}'),
                                                ),
                                              ],
                                            )),
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class AdminNotificationsScreen extends StatelessWidget {
//   const AdminNotificationsScreen({super.key});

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
//           // TextButton(
//           //   onPressed: () {
//           //     Get.back();
//           //     controller.delete(id);
//           //   },
//           //   style: TextButton.styleFrom(foregroundColor: Colors.red),
//           //   child: const Text('Delete'),
//           // ),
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
//     final controller = Get.put(AdminNotificationController());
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
//                                   Get.toNamed('/admin/notifications/create'),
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
//                                                 columns: [
//                                                   DataColumn(
//                                                       label: Text('User Id',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text(
//                                                           'Late Application Id',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Title',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Message',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Type',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Is Read',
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
//                                                 rows:
//                                                     (controller.notifications ??
//                                                             [])
//                                                         .map((item) => DataRow(
//                                                               cells: [
//                                                                 DataCell(Text(
//                                                                   (item?.userId?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.userId?.toString().substring(0, 15)}...'
//                                                                       : (item?.userId
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.lateApplicationId?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.lateApplicationId?.toString().substring(0, 15)}...'
//                                                                       : (item?.lateApplicationId
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.title?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.title?.toString().substring(0, 15)}...'
//                                                                       : (item?.title
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.message?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.message?.toString().substring(0, 15)}...'
//                                                                       : (item?.message
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.type?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.type?.toString().substring(0, 15)}...'
//                                                                       : (item?.type
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.isRead?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.isRead?.toString().substring(0, 15)}...'
//                                                                       : (item?.isRead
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
//                                                                               Get.toNamed('/admin/notifications/edit/${item.id}'),
//                                                                     ),
//                                                                     // IconButton(
//                                                                     //   icon: const Icon(
//                                                                     //       Icons
//                                                                     //           .delete,
//                                                                     //       color:
//                                                                     //           Colors.red),
//                                                                     //   onPressed: () => showDeleteDialog(
//                                                                     //       item!
//                                                                     //           .id,
//                                                                     //       controller),
//                                                                     // ),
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

// class AdminNotificationsScreen extends StatefulWidget {
//   const AdminNotificationsScreen({super.key});

//   @override
//   State<AdminNotificationsScreen> createState() =>
//       _AdminNotificationsScreenState();
// }

// class _AdminNotificationsScreenState extends State<AdminNotificationsScreen> {
//   late final AdminNotificationController controller;

//   @override
//   void initState() {
//     super.initState();
//     controller = Get.put(AdminNotificationController());
//     controller.index();
//   }

//   void _showDeleteDialog(String id) async {
//     await Get.dialog<bool>(
//       AlertDialog(
//         title: const Text('Confirm Delete'),
//         content: Text(
//             'Are you sure you want to delete this item? This action cannot be undone.'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(result: false),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             style: TextButton.styleFrom(
//               foregroundColor: Colors.red,
//             ),
//             onPressed: () async {
//               try {
//                 controller.isLoading.value = true;
//                 await controller.delete(id);
//                 Get.back(result: true);
//                 Get.snackbar(
//                   'Success',
//                   'Item deleted successfully',
//                   snackPosition: SnackPosition.TOP,
//                   backgroundColor: Colors.green,
//                   colorText: Colors.white,
//                 );
//                 await controller.index();
//               } catch (e) {
//                 Get.snackbar(
//                   'Error',
//                   'Failed to delete item: ${e.toString()}',
//                   snackPosition: SnackPosition.TOP,
//                   backgroundColor: Colors.red,
//                   colorText: Colors.white,
//                 );
//               } finally {
//                 controller.isLoading.value = false;
//               }
//             },
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//       barrierDismissible: false,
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
//       elevation: 1,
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
//                                   Get.toNamed('/admin/notifications/create'),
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
//                                                 columns: [
//                                                   DataColumn(
//                                                       label: Text('User Id',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text(
//                                                           'Late Application Id',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Title',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Message',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Type',
//                                                           style: TextStyle(
//                                                               color: Colors
//                                                                   .white))),
//                                                   DataColumn(
//                                                       label: Text('Is Read',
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
//                                                 rows:
//                                                     (controller.notifications ??
//                                                             [])
//                                                         .map((item) => DataRow(
//                                                               cells: [
//                                                                 DataCell(Text(
//                                                                   (item?.userId?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.userId?.toString().substring(0, 15)}...'
//                                                                       : (item?.userId
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.lateApplicationId?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.lateApplicationId?.toString().substring(0, 15)}...'
//                                                                       : (item?.lateApplicationId
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.title?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.title?.toString().substring(0, 15)}...'
//                                                                       : (item?.title
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.message?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.message?.toString().substring(0, 15)}...'
//                                                                       : (item?.message
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.type?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.type?.toString().substring(0, 15)}...'
//                                                                       : (item?.type
//                                                                               ?.toString() ??
//                                                                           ''),
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 )),
//                                                                 DataCell(Text(
//                                                                   (item?.isRead?.toString() ?? '')
//                                                                               .length >
//                                                                           15
//                                                                       ? '${item?.isRead?.toString().substring(0, 15)}...'
//                                                                       : (item?.isRead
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
//                                                                               Get.toNamed('/admin/notifications/edit/${item.id}'),
//                                                                     ),
//                                                                     IconButton(
//                                                                       icon: const Icon(
//                                                                           Icons
//                                                                               .delete,
//                                                                           color:
//                                                                               Colors.red),
//                                                                       onPressed:
//                                                                           () =>
//                                                                               _showDeleteDialog(item!.id),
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
