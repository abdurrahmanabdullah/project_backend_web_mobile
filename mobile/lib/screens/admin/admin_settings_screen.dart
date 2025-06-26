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
    final textFieldBgColor = isDark ? const Color(0xFF3C485A) : Colors.grey[50];
    final isMobile = MediaQuery.of(context).size.width < 600;

    return AppLayout(
      isAdmin: true,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 120,
            vertical: isMobile ? 16 : 30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.settings,
                      size: 24,
                      color: Colors.white,
                    ),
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
                    // Site Name and Contact Email in same row
                    isMobile
                        ? Column(
                            children: [
                              _buildTextFieldWithLabel(
                                label: 'Site Name',
                                hint: 'Enter your site name',
                                controller: controller.siteNameController,
                                bgColor: textFieldBgColor,
                                isDark: isDark,
                              ),
                              const SizedBox(height: 16),
                              _buildTextFieldWithLabel(
                                label: 'Contact Email',
                                hint: 'contact@gmail.com',
                                controller: controller.contactEmailController,
                                bgColor: textFieldBgColor,
                                isDark: isDark,
                              ),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _buildTextFieldWithLabel(
                                  label: 'Site Name',
                                  hint: 'Enter your site name',
                                  controller: controller.siteNameController,
                                  bgColor: textFieldBgColor,
                                  isDark: isDark,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildTextFieldWithLabel(
                                  label: 'Contact Email',
                                  hint: 'contact@gmail.com',
                                  controller: controller.contactEmailController,
                                  bgColor: textFieldBgColor,
                                  isDark: isDark,
                                ),
                              ),
                            ],
                          ),
                    const SizedBox(height: 16),

                    // Contact Phone
                    Container(
                      width: 450,
                      child: _buildTextFieldWithLabel(
                        label: 'Contact Phone',
                        hint: 'Enter phone number',
                        controller: controller.contactPhoneController,
                        bgColor: textFieldBgColor,
                        isDark: isDark,
                        isHalfWidth: !isMobile,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Site Description
                    Row(
                      children: [
                        const Icon(Icons.description,
                            size: 20, color: Colors.blue),
                        const SizedBox(width: 8),
                        Text(
                          'Site Description',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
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
                        filled: true,
                        fillColor: textFieldBgColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Site Logo and Favicon - Stack vertically on mobile
                    isMobile
                        ? Column(
                            children: [
                              _buildImageUpload(
                                title: 'Site Logo',
                                hint: 'Click to upload or drag and drop',
                                isDark: isDark,
                                extraText: 'PNG, JPG, GIF up to 2MB',
                              ),
                              const SizedBox(height: 16),
                              _buildImageUpload(
                                title: 'Site Favicon',
                                hint: 'Upload favicon',
                                isDark: isDark,
                                extraText: '16x16 or 32x32 pixels',
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              Expanded(
                                child: _buildImageUpload(
                                  title: 'Site Logo',
                                  hint: 'Click to upload or drag and drop',
                                  isDark: isDark,
                                  extraText: 'PNG, JPG, GIF up to 2MB',
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildImageUpload(
                                  title: 'Site Favicon',
                                  hint: 'Upload favicon',
                                  isDark: isDark,
                                  extraText: '16x16 or 32x32 pixels',
                                ),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: isMobile ? double.infinity : null,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.store();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Obx(
                      () => controller.isLoading?.value ?? false
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Save',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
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

  Widget _buildTextFieldWithLabel({
    required String label,
    required String hint,
    required TextEditingController controller,
    required Color? bgColor,
    required bool isDark,
    bool isHalfWidth = false,
  }) {
    return SizedBox(
      width: isHalfWidth ? MediaQuery.of(context).size.width * 0.5 : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _getIconForLabel(label),
                size: 20,
                color: Colors.blue,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: bgColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForLabel(String label) {
    switch (label) {
      case 'Site Name':
        return Icons.text_fields;
      case 'Contact Email':
        return Icons.email;
      case 'Contact Phone':
        return Icons.phone;
      default:
        return Icons.text_fields;
    }
  }

  Widget _buildImageUpload({
    required String title,
    required String hint,
    required bool isDark,
    String? extraText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              title == 'Site Logo' ? Icons.image : Icons.favorite,
              size: 20,
              color: Colors.blue,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 120,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey[300]!,
              width: 1,
              // Using solid border since dotted isn't available
              // For a true dotted effect, you'd need to use a custom painter
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_upload,
                  size: 32,
                  color: Colors.grey[500],
                ),
                const SizedBox(height: 8),
                Text(
                  hint,
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
                if (extraText != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    extraText,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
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
