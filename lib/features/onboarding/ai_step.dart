import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../domain/device_capabilities.dart';
import 'onboarding_controller.dart';
import 'step_layout.dart';

class AiStep extends StatelessWidget {
  const AiStep({super.key, required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final mode =
        controller.capabilities?.mode ?? LearningMode.offlineLearning;
    final isOffline = mode == LearningMode.offlineLearning;

    return StepLayout(
      title: 'What this means for you',
      subtitle: isOffline
          ? 'Your lessons and quizzes work fully offline. The AI tutor comes later, once a model is downloaded.'
          : 'This phone is ready to run the AI tutor without a connection.',
      children: [
        _ModeRow(
          title: 'Full local AI',
          body: 'The tutor answers on your phone with no internet.',
          tag: mode == LearningMode.fullLocalAi ? 'This phone now' : null,
        ),
        _ModeRow(
          title: 'Offline learning',
          body: 'Lessons, worked examples and quizzes. No AI tutor.',
          tag: isOffline ? 'This phone now' : null,
        ),
        const _ModeRow(
          title: 'Connected AI',
          body: 'Planned for later. It is switched off in this version.',
          tag: 'Off',
          last: true,
        ),
      ],
    );
  }
}

class _ModeRow extends StatelessWidget {
  const _ModeRow({
    required this.title,
    required this.body,
    this.tag,
    this.last = false,
  });

  final String title;
  final String body;
  final String? tag;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final active = tag == 'This phone now';
    return Container(
      margin: EdgeInsets.only(bottom: last ? 0 : MQSpace.s),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: MQColors.surface,
        borderRadius: MQRadius.all,
        border: Border.all(
          color: active ? MQColors.deep : MQColors.rule,
          width: active ? 2 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: MQText.label.copyWith(fontSize: 16, height: 22 / 16),
                ),
                const SizedBox(height: 2),
                Text(body, style: MQText.labelMuted),
              ],
            ),
          ),
          if (tag != null) ...[
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: active ? MQColors.deep : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(
                  color: active ? MQColors.deep : MQColors.muted,
                ),
              ),
              child: Text(
                tag!,
                style: MQText.caption.copyWith(
                  color: active ? MQColors.surface : MQColors.muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
