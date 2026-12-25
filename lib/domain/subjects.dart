import 'package:flutter/material.dart';

import '../app/theme/tokens.dart';

class Subject {
  const Subject({
    required this.id,
    required this.name,
    required this.blurb,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String blurb;
  final IconData icon;
  final Color color;
}

const List<Subject> kSubjects = [
  Subject(
    id: 'math',
    name: 'Mathematics',
    blurb: 'Numbers, algebra and geometry',
    icon: Icons.calculate_outlined,
    color: MQColors.math,
  ),
  Subject(
    id: 'english',
    name: 'English Language',
    blurb: 'Reading, writing and grammar',
    icon: Icons.menu_book_outlined,
    color: MQColors.english,
  ),
  Subject(
    id: 'science',
    name: 'Basic Science',
    blurb: 'Living things, matter and energy',
    icon: Icons.science_outlined,
    color: MQColors.science,
  ),
];

Subject? subjectById(String id) {
  for (final s in kSubjects) {
    if (s.id == id) return s;
  }
  return null;
}

class LearningGoal {
  const LearningGoal(this.id, this.label);
  final String id;
  final String label;
}

const List<LearningGoal> kGoals = [
  LearningGoal('exams', 'Pass my exams'),
  LearningGoal('catchup', 'Catch up on missed topics'),
  LearningGoal('practice', 'Practise more'),
  LearningGoal('offline', 'Study without data'),
];
