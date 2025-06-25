import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/admin/admin_settings_controller.dart';
import '../../app_layout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  late final AdminSettingsController controller;
  bool siteNameEnabled = false;
  bool contactEmailEnabled = true;
  bool contactPhoneEnabled = false;
  bool siteDescriptionEnabled = false;
  bool siteLogoEnabled = true;
  bool siteFaviconEnabled = false;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AdminSettingsController());
    controller.index();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;

    return AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.settings,
                    size: 30,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Admin Settings',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Configure your system',
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Site Name
                    Text(
                      'Site Name',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: controller.siteNameController,
                      decoration: InputDecoration(
                        hintText: 'Enter your site name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          // contentPadding: const EdgeInsets.symmetric(
                          //   horizontal: 12,
                          //   vertical: 14,
                          // ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Contact Email
                    Text(
                      'Contact Email',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: controller.contactEmailController,
                      decoration: InputDecoration(
                        hintText: 'contact@gmail.com',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Contact Phone
                    Text(
                      'Contact Phone',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: controller.contactPhoneController,
                      decoration: InputDecoration(
                          hintText: 'Enter phone number',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            // contentPadding: const EdgeInsets.symmetric(
                            //   horizontal: 12,
                            //   vertical: 14,
                            //),
                          )),
                    ),
                    const SizedBox(height: 16),

                    // Site Description
                    Text(
                      'Site Description',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Describe your website',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: controller.siteDescriptionController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Site Logo and Favicon in a row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Site Logo',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.image,
                                        size: 32,
                                        color: Colors.grey[500],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Upload Logo',
                                        style: TextStyle(
                                          color: Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Site Favicon',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.image,
                                        size: 32,
                                        color: Colors.grey[500],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Upload Favicon',
                                        style: TextStyle(
                                          color: Colors.grey[500],
                                        ),
                                      ),
                                      Text(
                                        '16x16 or 32x32 pixels',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.store();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Obx(
                    () => controller.isLoading?.value ?? false
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Save Settings',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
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
// class AdminSettingsScreen extends StatefulWidget {
//   const AdminSettingsScreen({super.key});

//   @override
//   State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
// }

// class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
//   late final AdminSettingsController controller;

//   @override
//   void initState() {
//     super.initState();
//     controller = Get.put(AdminSettingsController());
//     controller.index();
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
//                               'Site Settings',
//                               style: const TextStyle(
//                                   fontSize: 24, fontWeight: FontWeight.bold),
//                               textAlign: TextAlign.center,
//                             ),
//                             const SizedBox(height: 20),
//                             Form(
//                               key: controller.storeFormKey,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.siteNameController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Site Name',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Site Name is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller:
//                                           controller.siteDescriptionController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Site Description',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       maxLines: 4,
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Site Description is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.siteLogoController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Site Logo',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Site Logo is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller:
//                                           controller.siteFaviconController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Site Favicon',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Site Favicon is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller:
//                                           controller.contactEmailController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Contact Email',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Contact Email is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller:
//                                           controller.contactPhoneController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Contact Phone',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Contact Phone is required'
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
//                                                     : () => controller.store(),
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
