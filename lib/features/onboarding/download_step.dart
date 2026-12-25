import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../core/config/model_offer.dart';
import '../../shared/widgets/detail_rows.dart';
import '../../shared/widgets/mq_choice_tile.dart';
import 'onboarding_controller.dart';
import 'step_layout.dart';

class DownloadStep extends StatelessWidget {
  const DownloadStep({super.key, required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    const model = kPlannedModel;

    return StepLayout(
      title: 'AI tutor model',
      subtitle:
          'The model is a large file. You decide if and when to download it. Lessons never wait for it.',
      children: [
        DetailRows(
          rows: [
            DetailRow('Planned model', '${model.name} (not final)'),
            DetailRow('Quantisation', model.quantisation),
            DetailRow('Download size', 'About ${model.approxSizeMb} MB'),
          ],
        ),
        const SizedBox(height: MQSpace.s),
        Text(
          'The final model is chosen after tests on real phones.',
          style: MQText.caption,
        ),
        const SizedBox(height: MQSpace.m),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          decoration: BoxDecoration(
            color: MQColors.surface,
            borderRadius: MQRadius.all,
            border: Border.all(color: MQColors.rule),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Download on Wi-Fi only', style: MQText.label),
                    Text('Saves your mobile data.', style: MQText.labelMuted),
                  ],
                ),
              ),
              Semantics(
                label: 'Download on Wi-Fi only',
                child: Switch(value: c.wifiOnly, onChanged: c.setWifiOnly),
              ),
            ],
          ),
        ),
        const SizedBox(height: MQSpace.l),
        const FieldLabel('When do you want it?'),
        MQChoiceTile(
          title: 'Download now',
          subtitle: 'Starts from the Offline and Device screen.',
          selected: c.modelChoice == ModelChoice.now,
          onTap: () => c.setModelChoice(ModelChoice.now),
        ),
        const SizedBox(height: MQSpace.s),
        MQChoiceTile(
          title: 'Download later',
          subtitle: 'You can start it from Offline and Device any time.',
          selected: c.modelChoice == ModelChoice.later,
          onTap: () => c.setModelChoice(ModelChoice.later),
        ),
        const SizedBox(height: MQSpace.s),
        MQChoiceTile(
          title: 'Skip',
          subtitle: 'Stay in offline learning mode.',
          selected: c.modelChoice == ModelChoice.skip,
          onTap: () => c.setModelChoice(ModelChoice.skip),
        ),
        const SizedBox(height: MQSpace.m),
        Text(
          'This version has no AI runtime yet, so downloads begin once the tutor engine is added.',
          style: MQText.caption,
        ),
      ],
    );
  }
}
