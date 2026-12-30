import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Admin log of every lost and damaged cloth.
class IncidentsPage extends StatefulWidget {
  const IncidentsPage({super.key});

  @override
  State<IncidentsPage> createState() => _IncidentsPageState();
}

class _IncidentsPageState extends State<IncidentsPage> {
  final _controller = Get.find<LaundryController>();
  ClothStatus? _type;

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Lost and damaged')),
      body: Obx(() {
        if (!_controller.isAdmin) {
          return const EmptyState(Icons.lock_outline, 'Only for the admin',
              'Switch to the Admin role to see this log.');
        }
        final all = _controller.incidents.toList();
        final incidents = all
            .where((incident) => _type == null || incident.type == _type)
            .toList();
        return LaundryList(children: [
          ChoiceRow<ClothStatus?>(
            values: const [null, ClothStatus.lost, ClothStatus.damaged],
            selected: _type,
            label: (type) => '${type?.label ?? 'All'} '
                '(${all.where((i) => type == null || i.type == type).length})',
            onSelected: (type) => setState(() => _type = type),
          ),
          const SizedBox(height: 12),
          if (incidents.isEmpty)
            const EmptyState(Icons.verified_outlined, 'Nothing reported',
                'Lost and damaged clothes appear here.'),
          for (final incident in incidents)
            LaundryCard(
              onTap: () =>
                  Get.toNamed('/laundry/orders/view/${incident.orderId}'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                      child: Text('${incident.color} ${incident.clothType}',
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                    ),
                    StatusPill.cloth(incident.type, colors),
                  ]),
                  const SizedBox(height: 8),
                  ClothTag(incident.tagId),
                  const SizedBox(height: 8),
                  InfoRow('Reason', incident.reason),
                  InfoRow('Department', incident.department),
                  InfoRow('Reported by', incident.reportedBy),
                  InfoRow('Time', dateTime(incident.at)),
                  InfoRow('Order', incident.orderId),
                ],
              ),
            ),
        ]);
      }),
    );
  }
}
