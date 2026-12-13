import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/section_card.dart';

/// One of the four cards of the Today summary.
class TodaySummaryCard extends StatelessWidget {
  const TodaySummaryCard({
    required this.title,
    required this.icon,
    required this.children,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title)),
              Icon(icon, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}
