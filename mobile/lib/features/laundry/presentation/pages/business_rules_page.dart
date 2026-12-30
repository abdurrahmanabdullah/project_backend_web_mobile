import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_rules.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

/// Fixed charges, and a switch for every question the client still has to
/// answer. Changes only count for new orders.
class BusinessRulesPage extends StatelessWidget {
  const BusinessRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LaundryController>();
    final colors = LaundryColors.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Business rules')),
      body: Obx(() {
        final rules = controller.rules.value;
        if (!controller.isAdmin) {
          return const EmptyState(Icons.lock_outline, 'Only for the admin',
              'Switch to the Admin role to see the rules.');
        }
        void save(LaundryRules value) => controller.rules.value = value;

        return LaundryList(children: [
          const SectionTitle('Agreed'),
          LaundryCard(
            child: Column(children: [
              InfoRow('Default damage charge',
                  money(LaundryRules.defaultDamageCharge)),
              InfoRow('Friday charge', money(LaundryRules.fridayCharge)),
              InfoRow('Pick-up / Drop-off charge',
                  money(LaundryRules.serviceCharge)),
              const InfoRow('Orders after 12:00 PM',
                  '+${LaundryRules.lateOrderDays} days'),
            ]),
          ),
          const SectionTitle('Waiting for the client'),
          NoticeBox(Icons.help_outline, 'These are assumptions', colors.amber,
              message: 'Change them when the client answers. Existing orders '
                  'keep the charges they were made with.'),
          _Choice(
            'What does the damage charge apply to?',
            ChoiceRow(
              values: DamageChargeScope.values,
              selected: rules.damageScope,
              label: (scope) => scope.label,
              onSelected: (scope) => save(rules.copyWith(damageScope: scope)),
            ),
          ),
          _Choice(
            'How often does the Friday charge count?',
            ChoiceRow(
              values: FridayChargeScope.values,
              selected: rules.fridayScope,
              label: (scope) => scope.label,
              onSelected: (scope) => save(rules.copyWith(fridayScope: scope)),
            ),
          ),
          _Choice(
            'Delivery days for orders before 12:00 PM',
            ChoiceRow(
              values: const [1, 2, 3, 4],
              selected: rules.normalOrderDays,
              label: (days) => days == 1 ? '1 day' : '$days days',
              onSelected: (days) => save(rules.copyWith(normalOrderDays: days)),
            ),
          ),
          _Choice(
            'Which services may a salesman take?',
            ChoiceRow(
              values: SalesmanServices.values,
              selected: rules.salesmanServices,
              label: (services) => services.label,
              onSelected: (services) =>
                  save(rules.copyWith(salesmanServices: services)),
            ),
          ),
          LaundryCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(children: [
              for (final (title, value, change) in [
                (
                  'Charge 70 TK for Pick-up',
                  rules.chargePickUp,
                  (bool on) => rules.copyWith(chargePickUp: on)
                ),
                (
                  'Charge 70 TK for Drop-off',
                  rules.chargeDropOff,
                  (bool on) => rules.copyWith(chargeDropOff: on)
                ),
                (
                  'The 70 TK can be paid when ordering',
                  rules.collectServiceChargeAtOrder,
                  (bool on) => rules.copyWith(collectServiceChargeAtOrder: on)
                ),
                (
                  'Count Fridays as delivery days',
                  rules.countFridays,
                  (bool on) => rules.copyWith(countFridays: on)
                ),
                (
                  'Deliver an order in parts',
                  rules.deliverInParts,
                  (bool on) => rules.copyWith(deliverInParts: on)
                ),
                (
                  'More than one shop and factory',
                  rules.multipleLocations,
                  (bool on) => rules.copyWith(multipleLocations: on)
                ),
                (
                  'Factory may report lost and damaged',
                  rules.factoryCanReportIncidents,
                  (bool on) => rules.copyWith(factoryCanReportIncidents: on)
                ),
              ])
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(title),
                  value: value,
                  onChanged: (on) => save(change(on)),
                ),
            ]),
          ),
        ]);
      }),
    );
  }
}

class _Choice extends StatelessWidget {
  final String title;
  final Widget child;

  const _Choice(this.title, this.child);

  @override
  Widget build(BuildContext context) => LaundryCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            child,
          ],
        ),
      );
}
