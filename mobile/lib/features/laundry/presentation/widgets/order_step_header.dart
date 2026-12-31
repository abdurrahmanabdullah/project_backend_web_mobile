import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

class OrderStep {
  final String title;
  final IconData icon;
  final bool isDone;

  const OrderStep(this.title, this.icon, {required this.isDone});
}

/// The steps of a new order, joined by lines. Every step can be opened at any
/// time: a tick means it is finished, a "!" that it was skipped.
class OrderStepHeader extends StatelessWidget {
  final List<OrderStep> steps;
  final int current;
  final ValueChanged<int> onSelected;

  const OrderStepHeader({
    super.key,
    required this.steps,
    required this.current,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Material(
      color: colors.surface,
      shape: Border(bottom: BorderSide(color: colors.border)),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (index, step) in steps.indexed)
                Expanded(child: _step(context, index, step)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _step(BuildContext context, int index, OrderStep step) {
    final colors = LaundryColors.of(context);
    final isCurrent = index == current;
    final isSkipped = !step.isDone && index < current;
    final color = isSkipped
        ? colors.red
        : step.isDone || isCurrent
            ? colors.primary
            : colors.muted;
    final isFilled = step.isDone || isCurrent;

    Widget line(bool isVisible, bool isDone) => Expanded(
          child: Container(
            height: 2,
            color: !isVisible
                ? Colors.transparent
                : isDone
                    ? colors.primary
                    : colors.border,
          ),
        );

    return Semantics(
      button: true,
      selected: isCurrent,
      label: isSkipped ? 'Not finished' : (step.isDone ? 'Finished' : null),
      child: InkWell(
        onTap: () => onSelected(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Row(
                children: [
                  line(index > 0, index > 0 && steps[index - 1].isDone),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isFilled ? color : colors.surface,
                      border: Border.all(
                          color: isFilled || isSkipped ? color : colors.border,
                          width: 2),
                    ),
                    child: Icon(
                      isSkipped
                          ? Icons.priority_high
                          : step.isDone && !isCurrent
                              ? Icons.check
                              : step.icon,
                      size: 18,
                      color: isFilled
                          ? Theme.of(context).colorScheme.onPrimary
                          : color,
                    ),
                  ),
                  line(index < steps.length - 1, step.isDone),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                step.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isCurrent ? colors.text : color,
                  fontSize: 12,
                  fontWeight: isCurrent ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
