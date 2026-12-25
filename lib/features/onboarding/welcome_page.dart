import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../shared/widgets/logo_mark.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  static const _facts = [
    (
      'Lessons stay on your phone',
      'Download a lesson once and open it any time, with or without data.'
    ),
    (
      'Practise and see why',
      'Quizzes explain every answer and save your score on this device.'
    ),
    (
      'An AI tutor that works offline',
      'Download a model once and ask questions without a connection, on phones that can run it.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      children: [
        const Align(alignment: Alignment.centerLeft, child: LogoMark(height: 120)),
        const SizedBox(height: MQSpace.xl),
        Semantics(
          header: true,
          child: Text(
            'Learn anywhere. Even when the internet isn’t there.',
            style: MQText.display,
          ),
        ),
        const SizedBox(height: MQSpace.m),
        Text(
          'Mirai-Q keeps your lessons, practice quizzes and an AI tutor on your phone, so study does not stop when the signal does.',
          style: MQText.bodyMuted,
        ),
        const SizedBox(height: MQSpace.xl),
        for (var i = 0; i < _facts.length; i++) ...[
          const Divider(height: 1, thickness: 1, color: MQColors.rule),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_facts[i].$1, style: MQText.label.copyWith(fontSize: 16, height: 22 / 16)),
                const SizedBox(height: 4),
                Text(_facts[i].$2, style: MQText.labelMuted),
              ],
            ),
          ),
        ],
        const Divider(height: 1, thickness: 1, color: MQColors.rule),
      ],
    );
  }
}
