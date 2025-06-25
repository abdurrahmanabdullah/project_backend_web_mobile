import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/user/user_profile_controller.dart';
import '../../app_layout.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late final UserProfileController controller;
  bool _isImageSelected = false;
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    controller = Get.put(UserProfileController());
    controller.index();
  }

  Future<void> _pickImage() async {
    // Implement image picking logic here
    setState(() {
      _isImageSelected = true;
      _imagePath = 'path_to_selected_image'; // Update with actual path
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF121F32) : Colors.white;
    final cardTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final inputFillColor = isDark ? const Color(0xFF1A2B4C) : Colors.grey[100];
    final hintColor = isDark ? Colors.white38 : Colors.black38;

    return AppLayout(
      isUser: true,
      child: Container(
        color: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Header Section
                  Column(
                    children: [
                      Text(
                        'User Profile',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: cardTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Manage Your User Profile',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Profile Form Card with full-width blue header
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Full-width blue header
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue[500],
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Update Profile',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Keep your information up to date',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Rest of the content with padding
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 24),

                              // Profile Image Section
                              Center(
                                child: GestureDetector(
                                  onTap: _pickImage,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          color: inputFillColor,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          border: Border.all(
                                            color: Colors.grey[300]!,
                                            width: 1,
                                          ),
                                        ),
                                        child: _isImageSelected &&
                                                _imagePath != null
                                            ? ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                child: Image.network(
                                                  _imagePath!,
                                                  fit: BoxFit.cover,
                                                ),
                                              )
                                            : Icon(
                                                Icons.person,
                                                size: 40,
                                                color: hintColor,
                                              ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: Colors.blue[500],
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.camera_alt,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Center(
                                child: Text(
                                  'Click to upload profile photo',
                                  style: TextStyle(
                                    color: secondaryTextColor,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Form Fields - Name and Email in single row
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildProfileField(
                                      context: context,
                                      label: 'Name',
                                      value: 'Jack Dawson',
                                      icon: Icons.person,
                                      iconColor: Colors.red[400]!,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: _buildProfileField(
                                      context: context,
                                      label: 'Email',
                                      value: 'fire@mongrec.com',
                                      icon: Icons.email,
                                      iconColor: Colors.green[400]!,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildProfileField(
                                context: context,
                                label: 'Phone',
                                value: '2669876135',
                                icon: Icons.phone,
                                iconColor: Colors.yellow[600]!,
                              ),
                              const SizedBox(height: 32),

                              // Centered, smaller Update Button with icon
                              Center(
                                child: SizedBox(
                                  width: 150,
                                  height: 40,
                                  child: ElevatedButton.icon(
                                    onPressed: () => controller.updateProfile(),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue[500],
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      elevation: 2,
                                    ),
                                    icon: const Icon(
                                      Icons.upload,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    label: const Text(
                                      'UPDATE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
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
    );
  }

  Widget _buildProfileField({
    required BuildContext context,
    required String label,
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: iconColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A2B4C) : Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }
}
// class UserProfileScreen extends StatefulWidget {
//   const UserProfileScreen({super.key});

//   @override
//   State<UserProfileScreen> createState() => _UserProfileScreenState();
// }

// class _UserProfileScreenState extends State<UserProfileScreen> {
//   late final UserProfileController controller;

//   @override
//   void initState() {
//     super.initState();
//     controller = Get.put(UserProfileController());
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
//                               'Update Profile',
//                               style: const TextStyle(
//                                   fontSize: 24, fontWeight: FontWeight.bold),
//                               textAlign: TextAlign.center,
//                             ),
//                             const SizedBox(height: 20),
//                             Form(
//                               key: controller.updateProfileFormKey,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.nameController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Name',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Name is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.emailController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Email',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Email is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.phoneController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Phone',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Phone is required'
//                                               : null,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: TextFormField(
//                                       controller: controller.imageController,
//                                       decoration: InputDecoration(
//                                         labelText: 'Image',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       validator: (value) =>
//                                           value?.isEmpty ?? true
//                                               ? 'Image is required'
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
//                                             onPressed: controller
//                                                         .isLoading?.value ??
//                                                     false
//                                                 ? null
//                                                 : () =>
//                                                     controller.updateProfile(),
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
