import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

class MQChip extends StatelessWidget {
  const MQChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: selected ? MQColors.deep : MQColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: MQRadius.all,
          side: BorderSide(
            color: selected ? MQColors.deep : MQColors.rule,
            width: 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          excludeFromSemantics: true,
          customBorder: const RoundedRectangleBorder(borderRadius: MQRadius.all),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 64),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                widthFactor: 1,
                child: Text(
                  label,
                  style: MQText.label.copyWith(
                    color: selected ? MQColors.surface : MQColors.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
