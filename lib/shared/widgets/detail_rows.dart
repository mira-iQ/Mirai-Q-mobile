import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

class DetailRow {
  const DetailRow(this.label, this.value);
  final String label;
  final String value;
}

/// Label and value pairs separated by hairline rules.
class DetailRows extends StatelessWidget {
  const DetailRows({super.key, required this.rows});

  final List<DetailRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MQColors.surface,
        borderRadius: MQRadius.all,
        border: Border.all(color: MQColors.rule),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1, thickness: 1, color: MQColors.rule),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(rows[i].label, style: MQText.labelMuted),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: Text(rows[i].value, style: MQText.label),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
