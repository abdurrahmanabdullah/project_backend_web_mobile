import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/domain/entities/order_charges.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_widgets.dart';

class ChargeBreakdown extends StatelessWidget {
  final OrderCharges charges;
  final ServiceType serviceType;

  const ChargeBreakdown(this.charges, this.serviceType, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Column(
      children: [
        InfoRow('Laundry', money(charges.laundry)),
        InfoRow('Damage', money(charges.damage)),
        InfoRow('Friday charge', money(charges.friday)),
        InfoRow(
          '${serviceType.label} charge',
          money(charges.service),
          trailing: charges.service == 0
              ? null
              : charges.servicePaid
                  ? StatusPill('Paid', colors.green)
                  : StatusPill('Unpaid', colors.red),
        ),
        const Divider(),
        InfoRow('Total', money(charges.total), isBold: true),
        InfoRow('Paid', money(charges.paid), color: colors.green),
        InfoRow('Unpaid', money(charges.unpaid),
            isBold: true, color: charges.unpaid > 0 ? colors.red : null),
      ],
    );
  }
}
