import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../controllers/admin/admin_department_create_controller.dart';
import '../../app_layout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDepartmentsCreateScreen extends StatelessWidget {
  const AdminDepartmentsCreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminDepartmentCreateController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = isDark ? const Color(0xFF121F32) : Colors.white;
    final cardTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final inputFillColor = isDark ? const Color(0xFF1A2B4C) : Colors.grey[200];
    final hintColor = isDark ? Colors.white38 : Colors.black38;

    return AppLayout(
      isAdmin: true,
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
                            Icons.apartment,
                            color: cardTextColor,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'create_department',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: cardTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'messages.create_new_department_description',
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
                                'NAME *',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: controller.nameController,
                                style: TextStyle(color: cardTextColor),
                                decoration: InputDecoration(
                                  hintText:
                                      'messages.department_name_placeholder',
                                  hintStyle: TextStyle(color: hintColor),
                                  filled: true,
                                  fillColor: inputFillColor,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: (value) => value?.isEmpty ?? true
                                    ? 'Name is required'
                                    : null,
                              ),
                              const SizedBox(height: 34),
                              Center(
                                child: SizedBox(
                                  width: 200,
                                  height: 48,
                                  child: Obx(() => ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          backgroundColor: Colors.transparent,
                                          shadowColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        onPressed:
                                            controller.isLoading?.value ?? false
                                                ? null
                                                : () => controller.create(),
                                        child: Ink(
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFF00B4D8),
                                                Color(0xFF0077B6)
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Container(
                                            alignment: Alignment.center,
                                            child: controller
                                                        .isLoading?.value ??
                                                    false
                                                ? const CircularProgressIndicator(
                                                    color: Colors.white)
                                                : const Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Icon(Icons.send,
                                                          color: Colors.white,
                                                          size: 20),
                                                      SizedBox(width: 8),
                                                      Text(
                                                        'CREATE',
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
                                      )),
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
            ],
          ),
        ),
      ),
    );
  }
}

// class AdminDepartmentsCreateScreen extends StatelessWidget {
//   const AdminDepartmentsCreateScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminDepartmentCreateController());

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
//                               'Create Department',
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
