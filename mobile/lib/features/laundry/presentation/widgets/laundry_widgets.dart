import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:flutterbase/features/laundry/domain/entities/laundry_enums.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_order.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

String money(double amount) => '${NumberFormat('#,##0.##').format(amount)} TK';

String shortDate(DateTime date) => DateFormat('EEE, d MMM').format(date);

String fullDate(DateTime date) => DateFormat('d MMM yyyy').format(date);

String dateTime(DateTime date) => DateFormat('d MMM, h:mm a').format(date);

String clothes(int count) => count == 1 ? '1 cloth' : '$count clothes';

void showMessage(BuildContext context, String message) =>
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

/// Scrolling page body that stays readable on a tablet.
class LaundryList extends StatelessWidget {
  final List<Widget> children;
  final double bottomSpace;

  const LaundryList({super.key, required this.children, this.bottomSpace = 24});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 16, 16, bottomSpace),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      );
}

class LaundryCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;

  const LaundryCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: color ?? colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor ?? colors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const SectionTitle(this.title, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 36),
          child: Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
              ),
              if (action != null)
                TextButton(onPressed: onAction, child: Text(action!)),
            ],
          ),
        ),
      );
}

class StatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const StatusPill(this.label, this.color, {super.key});

  StatusPill.cloth(ClothStatus status, LaundryColors colors, {super.key})
      : label = status.label,
        color = colors.cloth(status);

  StatusPill.order(OrderStatus status, LaundryColors colors, {super.key})
      : label = status.label,
        color = colors.order(status);

  StatusPill.payment(PaymentStatus status, LaundryColors colors, {super.key})
      : label = status.label,
        color = colors.payment(status);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: LaundryColors.of(context).tint(color),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: TextStyle(
                color: color, fontSize: 12, fontWeight: FontWeight.w700)),
      );
}

/// Looks like the paper tag that hangs on the cloth.
class ClothTag extends StatelessWidget {
  final String? tagId;

  const ClothTag(this.tagId, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final color = tagId == null ? colors.muted : colors.primary;
    return Container(
      padding: const EdgeInsets.fromLTRB(7, 4, 9, 4),
      decoration: BoxDecoration(
        color: tagId == null ? null : colors.tint(color),
        border: Border.all(color: color.withValues(alpha: 0.45)),
        borderRadius: const BorderRadius.horizontal(
            left: Radius.circular(12), right: Radius.circular(4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: colors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 1.4),
            ),
          ),
          const SizedBox(width: 6),
          Text(tagId ?? 'No tag',
              style: TextStyle(
                  color: color, fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class Metric {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const Metric(this.label, this.value, this.icon, this.color, {this.onTap});
}

class MetricGrid extends StatelessWidget {
  final List<Metric> metrics;

  const MetricGrid(this.metrics, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return LayoutBuilder(builder: (context, constraints) {
      final columns = constraints.maxWidth > 560 ? 4 : 2;
      return Column(
        children: [
          for (var start = 0; start < metrics.length; start += columns)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = start; i < start + columns; i++) ...[
                    if (i > start) const SizedBox(width: 12),
                    Expanded(
                      child: i < metrics.length
                          ? _tile(metrics[i], colors)
                          : const SizedBox(),
                    ),
                  ],
                ],
              ),
            ),
        ],
      );
    });
  }

  Widget _tile(Metric metric, LaundryColors colors) => LaundryCard(
        onTap: metric.onTap,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(metric.icon, size: 18, color: metric.color),
                const SizedBox(width: 8),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(metric.value,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(metric.label,
                style: TextStyle(color: colors.muted, fontSize: 13)),
          ],
        ),
      );
}

/// Finished, unfinished and lost clothes of an order in one bar.
class OrderProgress extends StatelessWidget {
  final LaundryOrder order;

  const OrderProgress(this.order, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 8,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (count, color) in [
                  (order.completed, colors.green),
                  (order.lostOrDamaged, colors.red),
                  (order.incomplete, colors.border),
                ])
                  if (count > 0)
                    Expanded(flex: count, child: ColoredBox(color: color)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          [
            '${order.completed} of ${order.total} completed',
            if (order.lostOrDamaged > 0)
              '${order.lostOrDamaged} lost or damaged',
          ].join('  ·  '),
          style: TextStyle(color: colors.muted, fontSize: 13),
        ),
      ],
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? color;
  final Widget? trailing;

  const InfoRow(this.label, this.value,
      {super.key, this.isBold = false, this.color, this.trailing});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    final weight = isBold ? FontWeight.w800 : FontWeight.w600;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(label,
                style: TextStyle(
                    color: isBold ? colors.text : colors.muted,
                    fontWeight: isBold ? weight : null,
                    fontSize: 14)),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 5,
            child: Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                if (trailing != null) trailing!,
                Text(value,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                        color: color ?? colors.text,
                        fontWeight: weight,
                        fontSize: isBold ? 16 : 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const EmptyState(this.icon, this.title, this.message, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          Icon(icon, size: 40, color: colors.muted),
          const SizedBox(height: 12),
          Text(title,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(message,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.muted)),
        ],
      ),
    );
  }
}

/// Coloured message box, for example for missing clothes.
class NoticeBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final Color color;

  const NoticeBox(this.icon, this.title, this.color, {super.key, this.message});

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LaundryColors.of(context).tint(color),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style:
                          TextStyle(color: color, fontWeight: FontWeight.w700)),
                  if (message != null) ...[
                    const SizedBox(height: 2),
                    Text(message!, style: const TextStyle(fontSize: 13)),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
}

/// Buttons that stay at the bottom of the screen.
class BottomActions extends StatelessWidget {
  final List<Widget> children;

  const BottomActions({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Material(
      color: colors.surface,
      shape: Border(top: BorderSide(color: colors.border)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Row(
                children: [
                  for (final (index, child) in children.indexed) ...[
                    if (index > 0) const SizedBox(width: 12),
                    Expanded(child: child),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Row of chips where one is selected.
class ChoiceRow<T> extends StatelessWidget {
  final List<T> values;
  final T selected;
  final String Function(T value) label;
  final ValueChanged<T> onSelected;

  const ChoiceRow({
    super.key,
    required this.values,
    required this.selected,
    required this.label,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Wrap(
      spacing: 8,
      children: [
        for (final value in values)
          ChoiceChip(
            label: Text(label(value)),
            selected: value == selected,
            onSelected: (_) => onSelected(value),
            showCheckmark: false,
            backgroundColor: colors.surface,
            selectedColor: colors.tint(colors.primary),
            side: BorderSide(
                color: value == selected ? colors.primary : colors.border),
            labelStyle: TextStyle(
              color: value == selected ? colors.primary : colors.text,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}
