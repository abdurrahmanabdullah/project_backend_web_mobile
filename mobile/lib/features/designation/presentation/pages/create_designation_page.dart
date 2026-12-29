import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/designation/presentation/bloc/admin_designation_create_controller.dart';

class AdminDesignationCreatePage extends StatelessWidget {
  const AdminDesignationCreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminDesignationCreateController());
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
                            Icons.work_outline,
                            color: cardTextColor,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Create Designation',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: cardTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Create a new designation for your organization',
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
                              // Name Label
                              Text(
                                'NAME *',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Name Input
                              TextFormField(
                                controller: controller.nameController,
                                style: TextStyle(color: cardTextColor),
                                decoration: InputDecoration(
                                  hintText: 'Enter designation name',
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

                              // Department Label
                              Text(
                                'DEPARTMENT *',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Department Dropdown
                              Obx(() => DropdownButtonFormField<String>(
                                    value: controller
                                            .departmentIdController.text.isEmpty
                                        ? null
                                        : controller
                                            .departmentIdController.text,
                                    decoration: InputDecoration(
                                      hintText: 'Select department',
                                      hintStyle: TextStyle(color: hintColor),
                                      filled: true,
                                      fillColor: inputFillColor,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                    dropdownColor: backgroundColor,
                                    style: TextStyle(color: cardTextColor),
                                    items: controller.departments.map((option) {
                                      return DropdownMenuItem(
                                        value: option.id,
                                        child: Text(option.name ?? ''),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      controller.departmentIdController.text =
                                          value ?? '';
                                    },
                                    validator: (value) => value == null
                                        ? 'Department is required'
                                        : null,
                                  )),

                              const SizedBox(height: 40),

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

// class AdminDesignationCreatePage extends StatelessWidget {
//   const AdminDesignationCreatePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminDesignationCreateController());
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     controller.index();

//     return AppLayout(
//       isAdmin: true,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               padding: EdgeInsets.symmetric(
//                 horizontal: MediaQuery.of(context).size.width > 800 ? 100 : 20,
//                 vertical: 50,
//               ),
//               child: Column(
//                 children: [
//                   // Modern Header
//                   Center(
//                     child: Column(
//                       children: [
//                         Container(
//                           width: 80,
//                           height: 80,
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFF0891B2), Color(0xFF1D4ED8)],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                             ),
//                             borderRadius: BorderRadius.circular(40),
//                           ),
//                           child: const Icon(
//                             Icons.work_outline,
//                             size: 40,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Text(
//                           'Create Designation',
//                           style: TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                             color: isDark ? Colors.white : Colors.grey[800],
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           'Create a new designation for your organization',
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: isDark ? Colors.grey[300] : Colors.grey[600],
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 40),

//                   // Form Container
//                   Container(
//                     width: double.infinity,
//                     constraints: const BoxConstraints(maxWidth: 600),
//                     decoration: BoxDecoration(
//                       color: isDark ? Colors.grey[900] : Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 10,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     padding: const EdgeInsets.all(24),
//                     child: Form(
//                       key: controller.createFormKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Name Input
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Icon(Icons.label_outline,
//                                       size: 20, color: Colors.blue[400]),
//                                   const SizedBox(width: 8),
//                                   Text(
//                                     'NAME',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.bold,
//                                       color: isDark
//                                           ? Colors.grey[300]
//                                           : Colors.grey[700],
//                                       letterSpacing: 1,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '*',
//                                     style: TextStyle(
//                                       color: Colors.red[400],
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               TextFormField(
//                                 controller: controller.nameController,
//                                 decoration: InputDecoration(
//                                   hintText: 'Enter designation name',
//                                   filled: true,
//                                   fillColor: isDark
//                                       ? Colors.grey[800]
//                                       : Colors.grey[50],
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                   contentPadding: const EdgeInsets.symmetric(
//                                       horizontal: 16, vertical: 14),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                     borderSide: const BorderSide(
//                                       color: Color(0xFF0891B2),
//                                       width: 1.5,
//                                     ),
//                                   ),
//                                 ),
//                                 style: TextStyle(
//                                   color:
//                                       isDark ? Colors.white : Colors.grey[800],
//                                 ),
//                                 validator: (value) => value?.isEmpty ?? true
//                                     ? 'Name is required'
//                                     : null,
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 24),

//                           // Department Selection
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Icon(Icons.layers_outlined,
//                                       size: 20, color: Colors.purple[400]),
//                                   const SizedBox(width: 8),
//                                   Text(
//                                     'DEPARTMENT',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.bold,
//                                       color: isDark
//                                           ? Colors.grey[300]
//                                           : Colors.grey[700],
//                                       letterSpacing: 1,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '*',
//                                     style: TextStyle(
//                                       color: Colors.red[400],
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               DropdownButtonFormField<String>(
//                                 value: controller
//                                         .departmentIdController.text.isEmpty
//                                     ? null
//                                     : controller.departmentIdController.text,
//                                 decoration: InputDecoration(
//                                   hintText: 'Select department',
//                                   filled: true,
//                                   fillColor: isDark
//                                       ? Colors.grey[800]
//                                       : Colors.grey[50],
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                   contentPadding: const EdgeInsets.symmetric(
//                                       horizontal: 16, vertical: 12),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                     borderSide: const BorderSide(
//                                       color: Color(0xFF0891B2),
//                                       width: 1.5,
//                                     ),
//                                   ),
//                                 ),
//                                 style: TextStyle(
//                                   color:
//                                       isDark ? Colors.white : Colors.grey[800],
//                                 ),
//                                 dropdownColor:
//                                     isDark ? Colors.grey[800] : Colors.white,
//                                 items: controller.departments.map((option) {
//                                   return DropdownMenuItem(
//                                     value: option.id,
//                                     child: Text(
//                                       option.name ?? '',
//                                       style: TextStyle(
//                                         color: isDark
//                                             ? Colors.white
//                                             : Colors.grey[800],
//                                       ),
//                                     ),
//                                   );
//                                 }).toList(),
//                                 onChanged: (value) {
//                                   controller.departmentIdController.text =
//                                       value ?? '';
//                                 },
//                                 validator: (value) => value == null
//                                     ? 'Department is required'
//                                     : null,
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 40),

//                           // Submit Button
//                           Center(
//                             child: Obx(() {
//                               return SizedBox(
//                                 width: 200,
//                                 height: 50,
//                                 child: ElevatedButton(
//                                   onPressed:
//                                       controller.isLoading?.value ?? false
//                                           ? null
//                                           : () => controller.create(),
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: const Color(0xFF0891B2),
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                     elevation: 3,
//                                     shadowColor: Colors.blue.withOpacity(0.3),
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 24, vertical: 14),
//                                   ),
//                                   child: controller.isLoading?.value ?? false
//                                       ? const CircularProgressIndicator(
//                                           color: Colors.white,
//                                         )
//                                       : Row(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: const [
//                                             Icon(Icons.add,
//                                                 size: 20, color: Colors.white),
//                                             SizedBox(width: 8),
//                                             Text(
//                                               'CREATE',
//                                               style: TextStyle(
//                                                 fontSize: 16,
//                                                 fontWeight: FontWeight.bold,
//                                                 color: Colors.white,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                 ),
//                               );
//                             }),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:get/get.dart';
// import '../../controllers/admin/admin_designation_create_controller.dart';
// import '../../app_layout.dart';

// class AdminDesignationCreatePage extends StatelessWidget {
//   const AdminDesignationCreatePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdminDesignationCreateController());
//     controller.index();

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
//                               'Create Designation',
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
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 20.0),
//                                     child: DropdownButtonFormField<String>(
//                                       value: controller.departmentIdController
//                                               .text.isEmpty
//                                           ? null
//                                           : controller
//                                               .departmentIdController.text,
//                                       decoration: InputDecoration(
//                                         labelText: 'Department Id',
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                       items: controller.departments
//                                           .map(
//                                             (option) => DropdownMenuItem(
//                                               value: option.id,
//                                               child: Text(option.name ??
//                                                   option.name ??
//                                                   ''),
//                                             ),
//                                           )
//                                           .toList(),
//                                       onChanged: (value) => controller
//                                           .departmentIdController
//                                           .text = value ?? '',
//                                       validator: (value) => value == null
//                                           ? 'Department Id is required'
//                                           : null,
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
