import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../core/config/model_offer.dart';
import '../../core/storage/profile_store.dart';
import '../../domain/device_capabilities.dart';
import '../../domain/subjects.dart';
import '../../shared/widgets/detail_rows.dart';
import '../../shared/widgets/logo_mark.dart';
import '../../shared/widgets/mq_button.dart';

/// Placeholder for screen 2. It confirms that onboarding data was saved on
/// the device. The full dashboard is specified in doc 02, section 2.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.store,
    required this.onRestartSetup,
  });

  final ProfileStore store;
  final VoidCallback onRestartSetup;

  @override
  Widget build(BuildContext context) {
    final profile = store.profile;
    final caps = store.capabilities;
    final isGuest = profile?.isGuest ?? true;
    final name = profile?.displayName ?? 'there';
    final subjects = (profile?.subjectIds ?? const <String>[])
        .map((id) => subjectById(id)?.name)
        .whereType<String>()
        .join(', ');

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          children: [
            Row(
              children: [
                const LogoMark(height: 30),
                const SizedBox(width: 10),
                Text(
                  'Mirai-Q',
                  style: mqStyle(size: 18, height: 24, weight: 700, spacing: -0.2),
                ),
              ],
            ),
            const SizedBox(height: MQSpace.xl),
            Semantics(
              header: true,
              child: Text(
                isGuest ? 'Welcome to Mirai-Q' : 'Welcome, $name',
                style: MQText.display,
              ),
            ),
            const SizedBox(height: MQSpace.m),
            Text(
              'Your setup is saved on this phone. The dashboard is the next screen to build.',
              style: MQText.bodyMuted,
            ),
            const SizedBox(height: MQSpace.l),
            DetailRows(
              rows: [
                DetailRow('Class', profile?.grade ?? 'Not set'),
                DetailRow('Subjects', subjects.isEmpty ? 'Not set' : subjects),
                DetailRow(
                  'Learning mode',
                  modeTitle(caps?.mode ?? LearningMode.offlineLearning),
                ),
                DetailRow('AI model', modelChoiceLabel(store.modelChoice)),
              ],
            ),
            const SizedBox(height: MQSpace.l),
            MQButton(
              label: 'Restart setup',
              kind: MQButtonKind.secondary,
              onPressed: () async {
                await store.reset();
                if (context.mounted) onRestartSetup();
              },
            ),
          ],
        ),
      ),
    );
  }
}
