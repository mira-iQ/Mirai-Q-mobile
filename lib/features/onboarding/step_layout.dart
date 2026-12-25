import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

/// Shared scroll layout for onboarding steps: title, one line of context,
/// then the step's content.
class StepLayout extends StatelessWidget {
  const StepLayout({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      children: [
        Semantics(header: true, child: Text(title, style: MQText.title)),
        if (subtitle != null) ...[
          const SizedBox(height: MQSpace.s),
          Text(subtitle!, style: MQText.bodyMuted),
        ],
        const SizedBox(height: MQSpace.l),
        ...children,
      ],
    );
  }
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key, this.hint});

  final String text;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: MQSpace.s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: MQText.label),
          if (hint != null) Text(hint!, style: MQText.caption),
        ],
      ),
    );
  }
}
