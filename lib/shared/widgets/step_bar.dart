import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

class StepBar extends StatelessWidget {
  const StepBar({super.key, required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Step $current of $total',
      child: ExcludeSemantics(
        child: Row(
          children: [
            for (var i = 1; i <= total; i++) ...[
              Expanded(
                child: Container(
                  height: 4,
                  color: i <= current ? MQColors.deep : MQColors.rule,
                ),
              ),
              if (i < total) const SizedBox(width: 4),
            ],
          ],
        ),
      ),
    );
  }
}
