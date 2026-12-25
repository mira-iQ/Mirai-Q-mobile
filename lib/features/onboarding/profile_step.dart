import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';
import '../../domain/learner_profile.dart';
import '../../domain/subjects.dart';
import '../../shared/widgets/mq_choice_tile.dart';
import '../../shared/widgets/mq_chip.dart';
import '../../shared/widgets/mq_text_field.dart';
import 'onboarding_controller.dart';
import 'step_layout.dart';

class ProfileStep extends StatefulWidget {
  const ProfileStep({super.key, required this.controller});

  final OnboardingController controller;

  @override
  State<ProfileStep> createState() => _ProfileStepState();
}

class _ProfileStepState extends State<ProfileStep> {
  late final TextEditingController _name =
      TextEditingController(text: widget.controller.name);
  bool _nameTouched = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final nameError =
        _nameTouched && !c.nameValid && _name.text.isNotEmpty
            ? 'Use at least 2 letters.'
            : null;

    return StepLayout(
      title: 'Tell us about you',
      subtitle: 'This stays on your phone. Nothing is sent anywhere.',
      children: [
        MQTextField(
          label: 'Your name',
          hint: 'For example, Amina',
          controller: _name,
          maxLength: 40,
          errorText: nameError,
          onChanged: (v) {
            _nameTouched = true;
            c.setName(v);
          },
        ),
        const SizedBox(height: MQSpace.l),
        const FieldLabel('Level'),
        for (final level in EducationLevel.values) ...[
          MQChoiceTile(
            title: level.label,
            subtitle: '${level.grades.first} to ${level.grades.last}',
            selected: c.level == level,
            onTap: () => c.setLevel(level),
          ),
          const SizedBox(height: MQSpace.s),
        ],
        const SizedBox(height: MQSpace.m),
        FieldLabel(
          'Class',
          hint: c.level == null ? 'Choose a level first.' : null,
        ),
        if (c.level != null)
          Wrap(
            spacing: MQSpace.s,
            runSpacing: MQSpace.s,
            children: [
              for (final g in c.level!.grades)
                MQChip(
                  label: g,
                  selected: c.grade == g,
                  onTap: () => c.setGrade(g),
                ),
            ],
          ),
        const SizedBox(height: MQSpace.l),
        const FieldLabel('Language'),
        MQChoiceTile(
          title: c.language,
          subtitle: 'More languages are planned.',
          selected: true,
          onTap: null,
        ),
        const SizedBox(height: MQSpace.l),
        const FieldLabel('Subjects', hint: 'Pick at least one.'),
        for (final s in kSubjects) ...[
          MQChoiceTile(
            title: s.name,
            subtitle: s.blurb,
            multi: true,
            selected: c.subjects.contains(s.id),
            onTap: () => c.toggleSubject(s.id),
            leading: Icon(s.icon, color: s.color, size: 26),
          ),
          const SizedBox(height: MQSpace.s),
        ],
        const SizedBox(height: MQSpace.m),
        const FieldLabel('What do you want from Mirai-Q?', hint: 'Optional.'),
        Wrap(
          spacing: MQSpace.s,
          runSpacing: MQSpace.s,
          children: [
            for (final g in kGoals)
              MQChip(
                label: g.label,
                selected: c.goals.contains(g.id),
                onTap: () => c.toggleGoal(g.id),
              ),
          ],
        ),
      ],
    );
  }
}
