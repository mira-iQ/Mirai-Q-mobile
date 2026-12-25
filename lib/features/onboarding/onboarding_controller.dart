import 'package:flutter/foundation.dart';

import '../../core/config/model_offer.dart';
import '../../core/device/capability_probe.dart';
import '../../core/storage/profile_store.dart';
import '../../domain/device_capabilities.dart';
import '../../domain/learner_profile.dart';

enum OnboardingStage { welcome, profile, device, ai, download, finish }

class OnboardingController extends ChangeNotifier {
  OnboardingController({
    required ProfileStore store,
    required CapabilityProbe probe,
  })  : _store = store,
        _probe = probe;

  final ProfileStore _store;
  final CapabilityProbe _probe;

  OnboardingStage stage = OnboardingStage.welcome;

  // Step 1: learner profile
  String name = '';
  EducationLevel? level;
  String? grade;
  final String language = 'English';
  final Set<String> subjects = <String>{};
  final Set<String> goals = <String>{};

  // Step 2: device check
  DeviceCapabilities? capabilities;
  bool probing = false;

  // Step 4: model download choice
  ModelChoice modelChoice = ModelChoice.later;
  bool wifiOnly = true;

  // Finish
  bool saving = false;
  String? saveError;

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  int get stepNumber {
    switch (stage) {
      case OnboardingStage.welcome:
        return 0;
      case OnboardingStage.profile:
        return 1;
      case OnboardingStage.device:
        return 2;
      case OnboardingStage.ai:
        return 3;
      case OnboardingStage.download:
      case OnboardingStage.finish:
        return 4;
    }
  }

  static const int totalSteps = 4;

  bool get nameValid => name.trim().length >= 2;

  bool get profileValid =>
      nameValid && level != null && grade != null && subjects.isNotEmpty;

  String? get missingHint {
    final missing = <String>[];
    if (!nameValid) missing.add('your name');
    if (level == null) {
      missing.add('your level and class');
    } else if (grade == null) {
      missing.add('your class');
    }
    if (subjects.isEmpty) missing.add('a subject');
    if (missing.isEmpty) return null;
    if (missing.length == 1) return 'To continue, add ${missing.first}.';
    final head = missing.sublist(0, missing.length - 1).join(', ');
    return 'To continue, add $head and ${missing.last}.';
  }

  void setName(String value) {
    name = value;
    _notify();
  }

  void setLevel(EducationLevel value) {
    if (level == value) return;
    level = value;
    if (grade != null && !value.grades.contains(grade)) grade = null;
    _notify();
  }

  void setGrade(String value) {
    grade = value;
    _notify();
  }

  void toggleSubject(String id) {
    if (!subjects.remove(id)) subjects.add(id);
    _notify();
  }

  void toggleGoal(String id) {
    if (!goals.remove(id)) goals.add(id);
    _notify();
  }

  void setModelChoice(ModelChoice value) {
    modelChoice = value;
    _notify();
  }

  void setWifiOnly(bool value) {
    wifiOnly = value;
    _notify();
  }

  void next() {
    switch (stage) {
      case OnboardingStage.welcome:
        stage = OnboardingStage.profile;
        break;
      case OnboardingStage.profile:
        if (!profileValid) return;
        stage = OnboardingStage.device;
        runProbe();
        break;
      case OnboardingStage.device:
        if (probing) return;
        stage = OnboardingStage.ai;
        break;
      case OnboardingStage.ai:
        stage = OnboardingStage.download;
        break;
      case OnboardingStage.download:
        stage = OnboardingStage.finish;
        break;
      case OnboardingStage.finish:
        return;
    }
    saveError = null;
    _notify();
  }

  void back() {
    switch (stage) {
      case OnboardingStage.welcome:
        return;
      case OnboardingStage.profile:
        stage = OnboardingStage.welcome;
        break;
      case OnboardingStage.device:
        stage = OnboardingStage.profile;
        break;
      case OnboardingStage.ai:
        stage = OnboardingStage.device;
        break;
      case OnboardingStage.download:
        stage = OnboardingStage.ai;
        break;
      case OnboardingStage.finish:
        stage = OnboardingStage.download;
        break;
    }
    saveError = null;
    _notify();
  }

  Future<void> runProbe() async {
    if (probing) return;
    probing = true;
    capabilities = null;
    _notify();
    DeviceCapabilities result;
    try {
      result = await _probe.run();
    } catch (_) {
      result = DeviceCapabilities.unknown();
    }
    capabilities = result;
    probing = false;
    _notify();
  }

  LearnerProfile buildProfile() => LearnerProfile(
        displayName: name.trim(),
        level: level,
        grade: grade,
        language: language,
        subjectIds: subjects.toList(),
        goalIds: goals.toList(),
      );

  /// Saves the learner profile on this device. No network involved.
  Future<bool> save() => _save(
        profile: buildProfile(),
        caps: capabilities ?? DeviceCapabilities.unknown(),
        choice: modelChoice,
        wifi: wifiOnly,
      );

  Future<bool> saveGuest() => _save(
        profile: LearnerProfile.guest(),
        caps: DeviceCapabilities.unknown(),
        choice: ModelChoice.skip,
        wifi: true,
      );

  Future<bool> _save({
    required LearnerProfile profile,
    required DeviceCapabilities caps,
    required ModelChoice choice,
    required bool wifi,
  }) async {
    if (saving) return false;
    saving = true;
    saveError = null;
    _notify();
    try {
      await _store.completeOnboarding(
        profile: profile,
        capabilities: caps,
        modelChoice: choice,
        wifiOnly: wifi,
      );
      saving = false;
      _notify();
      return true;
    } catch (_) {
      saving = false;
      saveError =
          'Your profile could not be saved on this phone. Free some storage and try again.';
      _notify();
      return false;
    }
  }
}
