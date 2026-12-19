import 'package:material_ui/material_ui.dart';

import '../../entity/usage_totals.dart';

/// Thin bar split in helps, distracts and other.
class UsageSplitBar extends StatelessWidget {
  const UsageSplitBar({super.key, required this.totals});

  final UsageTotals totals;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (totals.total == 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          height: 10,
          child: ColoredBox(color: scheme.surfaceContainerHighest),
        ),
      );
    }
    Widget part(int minutes, Color color) => minutes == 0
        ? const SizedBox.shrink()
        : Expanded(flex: minutes, child: ColoredBox(color: color));
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: 10,
        child: Row(
          children: [
            part(totals.helps, scheme.primary),
            part(totals.distracts, scheme.secondary),
            part(totals.other, scheme.outlineVariant),
          ],
        ),
      ),
    );
  }
}
