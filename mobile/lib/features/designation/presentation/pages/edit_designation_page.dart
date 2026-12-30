import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:flutterbase/core/common/widgets/layout/app_layout.dart';
import 'package:flutterbase/features/designation/presentation/bloc/admin_designation_edit_controller.dart';

class AdminDesignationEditPage extends StatefulWidget {
  final String id;
  const AdminDesignationEditPage({super.key, required this.id});

  @override
  State<AdminDesignationEditPage> createState() =>
      _AdminDesignationEditScreenState();
}

class _AdminDesignationEditScreenState extends State<AdminDesignationEditPage> {
  late final AdminDesignationEditController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AdminDesignationEditController());
    controller.index(widget.id);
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),
                Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 600,
                    ),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text(
                              'Edit Designation',
                              style: const TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            Form(
                              key: controller.editFormKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20.0),
                                    child: TextFormField(
                                      controller: controller.nameController,
                                      decoration: InputDecoration(
                                        labelText: 'Name',
                                        border: const OutlineInputBorder(),
                                      ),
                                      validator: (value) =>
                                          value?.isEmpty ?? true
                                              ? 'Name is required'
                                              : null,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20.0),
                                    child: Obx(() =>
                                        DropdownButtonFormField<String>(
                                          value: controller
                                                  .departmentIdController
                                                  .text
                                                  .isEmpty
                                              ? null
                                              : controller
                                                  .departmentIdController.text,
                                          decoration: InputDecoration(
                                            labelText: 'Department Id',
                                            border: const OutlineInputBorder(),
                                          ),
                                          items: controller.departments
                                                  ?.map(
                                                    (option) =>
                                                        DropdownMenuItem(
                                                      value: option.id,
                                                      // ✅ FIXED: Use specific field for each relation
                                                      child: Text(
                                                          option.name ?? ''),
                                                    ),
                                                  )
                                                  .toList() ??
                                              [],
                                          onChanged: (value) => controller
                                              .departmentIdController
                                              .text = value ?? '',
                                          validator: (value) => value == null
                                              ? 'Department Id is required'
                                              : null,
                                        )),
                                  ),
                                  const SizedBox(height: 20),
                                  Obx(() => Align(
                                        alignment: Alignment.centerLeft,
                                        child: SizedBox(
                                          width: 160,
                                          height: 45,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.cyan[700],
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                            ),
                                            onPressed: controller
                                                        .isLoading?.value ??
                                                    false
                                                ? null
                                                : () =>
                                                    controller.edit(widget.id),
                                            child: controller
                                                        .isLoading?.value ??
                                                    false
                                                ? const CircularProgressIndicator()
                                                : const Text(
                                                    'Submit',
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.white),
                                                  ),
                                          ),
                                        ),
                                      )),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
