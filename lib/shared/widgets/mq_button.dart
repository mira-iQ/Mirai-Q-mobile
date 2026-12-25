import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

enum MQButtonKind { primary, secondary, text }

class MQButton extends StatelessWidget {
  const MQButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = MQButtonKind.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final MQButtonKind kind;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    Color background;
    Color foreground;
    Color border;
    switch (kind) {
      case MQButtonKind.primary:
        background = enabled ? MQColors.deep : MQColors.rule;
        foreground = enabled ? MQColors.surface : MQColors.muted;
        border = background;
        break;
      case MQButtonKind.secondary:
        background = Colors.transparent;
        foreground = enabled ? MQColors.ink : MQColors.muted;
        border = enabled ? MQColors.ink : MQColors.rule;
        break;
      case MQButtonKind.text:
        background = Colors.transparent;
        foreground = enabled ? MQColors.deep : MQColors.muted;
        border = Colors.transparent;
        break;
    }

    return SizedBox(
      height: 52,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: MQRadius.all,
          side: BorderSide(color: border, width: 1.5),
        ),
        child: InkWell(
          onTap: onPressed,
          customBorder: const RoundedRectangleBorder(borderRadius: MQRadius.all),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: MQText.button.copyWith(color: foreground),
            ),
          ),
        ),
      ),
    );
  }
}
