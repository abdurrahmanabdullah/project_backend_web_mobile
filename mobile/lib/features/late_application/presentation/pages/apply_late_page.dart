import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/late_application/presentation/bloc/user_apply_late_controller.dart';

class UserApplyLatePage extends StatefulWidget {
  const UserApplyLatePage({super.key});

  @override
  State<UserApplyLatePage> createState() => _UserApplyLateScreenState();
}

class _UserApplyLateScreenState extends State<UserApplyLatePage> {
  late final UserApplyLateController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(UserApplyLateController());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF121F32) : Colors.white;
    final cardTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final inputFillColor = isDark ? const Color(0xFF1A2B4C) : Colors.grey[200];
    final hintColor = isDark ? Colors.white38 : Colors.black38;

    return AppLayout(
      isUser: true,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: 70.0,
          left: MediaQuery.of(context).size.width < 600 ? 40.0 : 0.0,
          right: MediaQuery.of(context).size.width < 600 ? 40.0 : 0.0,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),
              Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: 700, minHeight: 500),
                  child: Container(
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(50),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.blueAccent,
                          child: Icon(
                            Icons.access_time,
                            color: cardTextColor,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Apply for Late Attendance',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: cardTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Submit your late attendance request with details',
                          style: TextStyle(
                            color: secondaryTextColor,
                            fontSize: 20,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Form(
                          key: controller.createFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'DATE *',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: controller.dateController,
                                style: TextStyle(color: cardTextColor),
                                decoration: InputDecoration(
                                  hintText: 'Select date',
                                  hintStyle: TextStyle(color: hintColor),
                                  filled: true,
                                  fillColor: inputFillColor,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Icon(
                                    Icons.calendar_today,
                                    color: hintColor,
                                  ),
                                ),
                                readOnly: true,
                                onTap: () async {
                                  final date = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2100),
                                  );
                                  if (date != null) {
                                    controller.dateController.text =
                                        DateFormat('yyyy-MM-dd').format(date);
                                  }
                                },
                                validator: (value) => value?.isEmpty ?? true
                                    ? 'Date is required'
                                    : null,
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'REASON *',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: controller.reasonController,
                                style: TextStyle(color: cardTextColor),
                                decoration: InputDecoration(
                                  hintText: 'Enter reason for late attendance',
                                  hintStyle: TextStyle(color: hintColor),
                                  filled: true,
                                  fillColor: inputFillColor,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                maxLines: 4,
                                validator: (value) => value?.isEmpty ?? true
                                    ? 'Reason is required'
                                    : null,
                              ),
                              const SizedBox(height: 34),
                              Center(
                                child: Obx(() {
                                  final isLoading =
                                      controller.isLoading?.value ?? false;

                                  return SizedBox(
                                    width: 200,
                                    height: 48,
                                    child: ElevatedButton(
                                      onPressed: isLoading
                                          ? null
                                          : () => controller.create(),
                                      style: ButtonStyle(
                                        backgroundColor: MaterialStateProperty
                                            .resolveWith<Color>(
                                          (states) {
                                            if (states.contains(
                                                MaterialState.disabled)) {
                                              return Colors
                                                  .blueGrey; // Disabled color
                                            }
                                            return Colors.transparent;
                                          },
                                        ),
                                        elevation: MaterialStateProperty.all(0),
                                        padding: MaterialStateProperty.all(
                                            const EdgeInsets.symmetric(
                                                horizontal: 0)),
                                        shape: MaterialStateProperty.all(
                                          RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        overlayColor: MaterialStateProperty.all(
                                            Colors.white.withOpacity(
                                                0.1)), // Hover effect
                                      ),
                                      child: Ink(
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF00B4D8),
                                              Color(0xFF0077B6),
                                            ],
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: double.infinity,
                                          height: double.infinity,
                                          child: isLoading
                                              ? const CircularProgressIndicator(
                                                  color: Colors.white)
                                              : const Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(Icons.send,
                                                        color: Colors.white,
                                                        size: 20),
                                                    SizedBox(width: 8),
                                                    Text(
                                                      'SUBMIT',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16,
                                                        letterSpacing: 1,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// class UserApplyLatePage extends StatefulWidget {
//   const UserApplyLatePage({super.key});

//   @override
//   State<UserApplyLatePage> createState() => _UserApplyLateScreenState();
// }

// class _UserApplyLateScreenState extends State<UserApplyLatePage> {
//   late final UserApplyLateController controller;

//   @override
//   void initState() {
//     super.initState();
//     controller = Get.put(UserApplyLateController());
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
//         leading: Icon(Icons.person, color: Colors.blue),
//       ),
//     );
//   }

//   Widget _buildStatCard(
//       String title, String value, IconData icon, Color color) {
//     return Card(
//       elevation: 3,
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

//   Widget _buildUserCard(String title, Widget content) {
//     return Card(
//       margin: const EdgeInsets.all(8),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//             const SizedBox(height: 12),
//             content,
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildUserActionButton(
//       String label, IconData icon, VoidCallback onPressed,
//       {Color? color}) {
//     return ElevatedButton.icon(
//       onPressed: onPressed,
//       icon: Icon(icon),
//       label: Text(label),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: color ?? Colors.blue,
//         foregroundColor: Colors.white,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AppLayout(
//       isUser: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 50),
//                 Center(
//                   child: ConstrainedBox(
//                     constraints: BoxConstraints(
//                       maxWidth: 600,
//                     ),
//                     child: Card(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       elevation: 4,
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           children: [
//                             Text(
//                               'Apply for Late Attendance',
//                               style: const TextStyle(
//                                   fontSize: 24, fontWeight: FontWeight.bold),
//                               textAlign: TextAlign.center,
//                             ),
//                             const SizedBox(height: 20),
//                             Form(
//                               key: controller.createFormKey,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.dateController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Date',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       readOnly: true,
//                                       onTap: () async {
//                                         final date = await showDatePicker(
//                                           context: context!,
//                                           initialDate: DateTime.now(),
//                                           firstDate: DateTime(2000),
//                                           lastDate: DateTime(2100),
//                                         );
//                                         if (date != null) {
//                                           controller.dateController.text =
//                                               DateFormat('yyyy-MM-dd')
//                                                   .format(date);
//                                         }
//                                       },
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Date is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.reasonController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Reason',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       maxLines: 4,
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Reason is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 20),
//                                   Obx(() => Align(
//                                         alignment: Alignment.centerLeft,
//                                         child: SizedBox(
//                                           width: 160,
//                                           height: 45,
//                                           child: ElevatedButton(
//                                             style: ElevatedButton.styleFrom(
//                                               backgroundColor: Colors.cyan[700],
//                                               shape: RoundedRectangleBorder(
//                                                 borderRadius:
//                                                     BorderRadius.circular(5),
//                                               ),
//                                             ),
//                                             onPressed:
//                                                 controller.isLoading?.value ??
//                                                         false
//                                                     ? null
//                                                     : () => controller.create(),
//                                             child: controller
//                                                         .isLoading?.value ??
//                                                     false
//                                                 ? const CircularProgressIndicator()
//                                                 : const Text(
//                                                     'Submit',
//                                                     style: TextStyle(
//                                                         fontSize: 16,
//                                                         color: Colors.white),
//                                                   ),
//                                           ),
//                                         ),
//                                       )),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
