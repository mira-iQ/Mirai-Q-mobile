enum EducationLevel {
  junior('Junior secondary', ['JSS 1', 'JSS 2', 'JSS 3']),
  senior('Senior secondary', ['SS 1', 'SS 2', 'SS 3']);

  const EducationLevel(this.label, this.grades);

  final String label;
  final List<String> grades;
}

class LearnerProfile {
  const LearnerProfile({
    required this.displayName,
    required this.level,
    required this.grade,
    required this.language,
    required this.subjectIds,
    required this.goalIds,
    this.isGuest = false,
  });

  factory LearnerProfile.guest() => const LearnerProfile(
        displayName: 'Guest',
        level: null,
        grade: null,
        language: 'English',
        subjectIds: [],
        goalIds: [],
        isGuest: true,
      );

  final String displayName;
  final EducationLevel? level;
  final String? grade;
  final String language;
  final List<String> subjectIds;
  final List<String> goalIds;
  final bool isGuest;

  Map<String, dynamic> toJson() => {
        'displayName': displayName,
        'level': level?.name,
        'grade': grade,
        'language': language,
        'subjectIds': subjectIds,
        'goalIds': goalIds,
        'isGuest': isGuest,
      };

  static LearnerProfile? fromJson(Map<String, dynamic> json) {
    try {
      final levelName = json['level'] as String?;
      return LearnerProfile(
        displayName: json['displayName'] as String? ?? 'Learner',
        level: levelName == null ? null : EducationLevel.values.byName(levelName),
        grade: json['grade'] as String?,
        language: json['language'] as String? ?? 'English',
        subjectIds: List<String>.from(json['subjectIds'] as List? ?? const []),
        goalIds: List<String>.from(json['goalIds'] as List? ?? const []),
        isGuest: json['isGuest'] as bool? ?? false,
      );
    } catch (_) {
      return null;
    }
  }
}
