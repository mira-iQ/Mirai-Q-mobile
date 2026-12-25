import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

/// A full-width selectable row. `multi` draws a square marker (several can
/// be chosen), otherwise a round marker (exactly one).
class MQChoiceTile extends StatelessWidget {
  const MQChoiceTile({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.multi = false,
    this.leading,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback? onTap;
  final bool multi;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final side = BorderSide(
      color: selected ? MQColors.deep : MQColors.rule,
      width: selected ? 2 : 1,
    );
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: subtitle == null ? title : '$title. $subtitle',
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: MQColors.surface,
        shape: RoundedRectangleBorder(borderRadius: MQRadius.all, side: side),
        child: InkWell(
          onTap: onTap,
          excludeFromSemantics: true,
          customBorder: const RoundedRectangleBorder(borderRadius: MQRadius.all),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: selected ? 15 : 16,
                vertical: selected ? 13 : 14,
              ),
              child: Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: MQText.label.copyWith(fontSize: 16, height: 22 / 16)),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(subtitle!, style: MQText.labelMuted),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  _Marker(selected: selected, multi: multi),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Marker extends StatelessWidget {
  const _Marker({required this.selected, required this.multi});

  final bool selected;
  final bool multi;

  @override
  Widget build(BuildContext context) {
    final color = selected ? MQColors.deep : MQColors.muted;
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: multi ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: multi ? BorderRadius.circular(2) : null,
        border: Border.all(color: color, width: 2),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: MQColors.deep,
                  shape: multi ? BoxShape.rectangle : BoxShape.circle,
                  borderRadius: multi ? BorderRadius.circular(1) : null,
                ),
              ),
            )
          : null,
    );
  }
}
