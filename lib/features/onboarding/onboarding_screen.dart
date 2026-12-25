import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../core/device/capability_probe.dart';
import '../../core/storage/profile_store.dart';
import '../../shared/widgets/logo_mark.dart';
import '../../shared/widgets/mq_button.dart';
import '../../shared/widgets/step_bar.dart';
import 'ai_step.dart';
import 'device_step.dart';
import 'download_step.dart';
import 'finish_step.dart';
import 'onboarding_controller.dart';
import 'profile_step.dart';
import 'welcome_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.store,
    required this.probe,
    required this.onFinished,
  });

  final ProfileStore store;
  final CapabilityProbe probe;
  final VoidCallback onFinished;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final OnboardingController _c = OnboardingController(
    store: widget.store,
    probe: widget.probe,
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final ok = await _c.save();
    if (ok && mounted) widget.onFinished();
  }

  Future<void> _guest() async {
    final ok = await _c.saveGuest();
    if (ok && mounted) widget.onFinished();
  }

  Widget _page(OnboardingStage stage) {
    switch (stage) {
      case OnboardingStage.welcome:
        return const WelcomePage();
      case OnboardingStage.profile:
        return ProfileStep(controller: _c);
      case OnboardingStage.device:
        return DeviceStep(controller: _c);
      case OnboardingStage.ai:
        return AiStep(controller: _c);
      case OnboardingStage.download:
        return DownloadStep(controller: _c);
      case OnboardingStage.finish:
        return FinishStep(controller: _c);
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return ListenableBuilder(
      listenable: _c,
      builder: (context, _) {
        final stage = _c.stage;
        return PopScope(
          canPop: stage == OnboardingStage.welcome,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _c.back();
          },
          child: Scaffold(
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  if (stage != OnboardingStage.welcome)
                    _Header(step: _c.stepNumber),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 180),
                      child: KeyedSubtree(
                        key: ValueKey(stage),
                        child: _page(stage),
                      ),
                    ),
                  ),
                  _BottomBar(
                    controller: _c,
                    onFinish: _finish,
                    onGuest: _guest,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Column(
        children: [
          Row(
            children: [
              const LogoMark(height: 30),
              const SizedBox(width: 10),
              Text(
                'Mirai-Q',
                style: mqStyle(size: 18, height: 24, weight: 700, spacing: -0.2),
              ),
              const Spacer(),
              Text('Step $step of ${OnboardingController.totalSteps}',
                  style: MQText.labelMuted),
            ],
          ),
          const SizedBox(height: MQSpace.m),
          StepBar(current: step, total: OnboardingController.totalSteps),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.controller,
    required this.onFinish,
    required this.onGuest,
  });

  final OnboardingController controller;
  final Future<void> Function() onFinish;
  final Future<void> Function() onGuest;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final stage = c.stage;

    String? hint;
    Widget primary;
    Widget? secondary;

    switch (stage) {
      case OnboardingStage.welcome:
        hint = c.saveError;
        primary = MQButton(
          label: 'Set up my profile',
          onPressed: c.saving ? null : c.next,
        );
        secondary = MQButton(
          label: 'Explore as a guest',
          kind: MQButtonKind.text,
          onPressed: c.saving ? null : onGuest,
        );
        break;
      case OnboardingStage.profile:
        hint = c.missingHint;
        primary = MQButton(
          label: 'Continue',
          onPressed: c.profileValid ? c.next : null,
        );
        break;
      case OnboardingStage.device:
        primary = MQButton(
          label: 'Continue',
          onPressed: c.probing ? null : c.next,
        );
        break;
      case OnboardingStage.ai:
      case OnboardingStage.download:
        primary = MQButton(label: 'Continue', onPressed: c.next);
        break;
      case OnboardingStage.finish:
        hint = c.saveError;
        primary = MQButton(
          label: c.saving
              ? 'Saving'
              : (c.saveError == null ? 'Go to dashboard' : 'Try again'),
          onPressed: c.saving ? null : onFinish,
        );
        break;
    }

    final showBack = stage != OnboardingStage.welcome;

    return Container(
      decoration: const BoxDecoration(
        color: MQColors.mist,
        border: Border(top: BorderSide(color: MQColors.rule)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hint != null) ...[
              Semantics(
                liveRegion: true,
                child: Text(
                  hint,
                  style: MQText.caption.copyWith(
                    color: c.saveError != null ? MQColors.danger : MQColors.muted,
                  ),
                ),
              ),
              const SizedBox(height: MQSpace.s),
            ],
            Row(
              children: [
                if (showBack) ...[
                  SizedBox(
                    width: 112,
                    child: MQButton(
                      label: 'Back',
                      kind: MQButtonKind.secondary,
                      onPressed: c.saving ? null : c.back,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(child: primary),
              ],
            ),
            if (secondary != null) secondary,
          ],
        ),
      ),
    );
  }
}
