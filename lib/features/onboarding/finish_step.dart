import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../core/config/model_offer.dart';
import '../../domain/device_capabilities.dart';
import '../../domain/subjects.dart';
import '../../shared/widgets/detail_rows.dart';
import 'onboarding_controller.dart';
import 'step_layout.dart';

class FinishStep extends StatelessWidget {
  const FinishStep({super.key, required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final subjectNames = c.subjects
        .map((id) => subjectById(id)?.name)
        .whereType<String>()
        .join(', ');
    final mode = c.capabilities?.mode ?? LearningMode.offlineLearning;

    return StepLayout(
      title: 'You are ready, ${c.name.trim()}',
      subtitle: 'Here is what Mirai-Q will save on this phone.',
      children: [
        DetailRows(
          rows: [
            DetailRow('Class', c.grade ?? ''),
            DetailRow('Subjects', subjectNames),
            DetailRow('Language', c.language),
            DetailRow('Learning mode', modeTitle(mode)),
            DetailRow('AI model', modelChoiceLabel(c.modelChoice)),
          ],
        ),
        const SizedBox(height: MQSpace.m),
        Text(
          'You can change any of this later.',
          style: MQText.caption,
        ),
      ],
    );
  }
}
