import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../shared/widgets/detail_rows.dart';
import '../../shared/widgets/mq_button.dart';
import '../../shared/widgets/skeleton.dart';
import 'onboarding_controller.dart';
import 'step_layout.dart';

class DeviceStep extends StatelessWidget {
  const DeviceStep({super.key, required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final caps = controller.capabilities;

    return StepLayout(
      title: 'Checking this phone',
      subtitle: 'Mirai-Q reports only what it can detect.',
      children: [
        if (controller.probing || caps == null)
          const _DeviceSkeleton()
        else ...[
          DetailRows(
            rows: [
              DetailRow('Device', caps.platformName),
              DetailRow(
                'System',
                caps.osVersion.isEmpty ? 'Not reported' : caps.osVersion,
              ),
              DetailRow(
                'Processor cores',
                caps.cpuCores > 0 ? '${caps.cpuCores}' : 'Not reported',
              ),
              DetailRow(
                'AI runtime',
                caps.nativeRuntimeAvailable
                    ? 'Available'
                    : 'Not in this version yet',
              ),
              const DetailRow(
                'Free storage',
                'Checked before any model download',
              ),
            ],
          ),
          const SizedBox(height: MQSpace.m),
          Text(
            'The AI tutor counts as supported only after a model loads on this phone. Until then Mirai-Q stays in offline learning mode.',
            style: MQText.caption,
          ),
          const SizedBox(height: MQSpace.m),
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 160,
              child: MQButton(
                label: 'Check again',
                kind: MQButtonKind.secondary,
                onPressed: controller.runProbe,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DeviceSkeleton extends StatelessWidget {
  const _DeviceSkeleton();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Checking this phone',
      liveRegion: true,
      child: Container(
        decoration: BoxDecoration(
          color: MQColors.surface,
          borderRadius: MQRadius.all,
          border: Border.all(color: MQColors.rule),
        ),
        child: Column(
          children: [
            for (var i = 0; i < 5; i++) ...[
              if (i > 0)
                const Divider(height: 1, thickness: 1, color: MQColors.rule),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                child: Row(
                  children: [
                    SkeletonBlock(width: 96, height: 14),
                    Spacer(),
                    SkeletonBlock(width: 140, height: 14),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
