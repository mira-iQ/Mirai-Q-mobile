import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/device_capabilities.dart';
import '../../domain/learner_profile.dart';
import '../config/model_offer.dart';

/// Local-first store for onboarding results. Nothing here touches the
/// network. The completion flag is written last, so a half-finished save
/// never counts as finished onboarding.
class ProfileStore {
  ProfileStore(this._prefs);

  final SharedPreferences _prefs;

  static const _kProfile = 'mq.profile';
  static const _kCapabilities = 'mq.capabilities';
  static const _kModelChoice = 'mq.modelChoice';
  static const _kWifiOnly = 'mq.wifiOnly';
  static const _kDone = 'mq.onboardingComplete';

  static Future<ProfileStore> open() async =>
      ProfileStore(await SharedPreferences.getInstance());

  bool get onboardingComplete => _prefs.getBool(_kDone) ?? false;

  LearnerProfile? get profile {
    final raw = _prefs.getString(_kProfile);
    if (raw == null) return null;
    try {
      return LearnerProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  DeviceCapabilities? get capabilities {
    final raw = _prefs.getString(_kCapabilities);
    if (raw == null) return null;
    try {
      return DeviceCapabilities.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  ModelChoice get modelChoice {
    final name = _prefs.getString(_kModelChoice);
    for (final c in ModelChoice.values) {
      if (c.name == name) return c;
    }
    return ModelChoice.later;
  }

  bool get wifiOnly => _prefs.getBool(_kWifiOnly) ?? true;

  Future<void> completeOnboarding({
    required LearnerProfile profile,
    required DeviceCapabilities capabilities,
    required ModelChoice modelChoice,
    required bool wifiOnly,
  }) async {
    final ok = <bool>[
      await _prefs.setString(_kProfile, jsonEncode(profile.toJson())),
      await _prefs.setString(_kCapabilities, jsonEncode(capabilities.toJson())),
      await _prefs.setString(_kModelChoice, modelChoice.name),
      await _prefs.setBool(_kWifiOnly, wifiOnly),
    ];
    if (ok.contains(false)) {
      throw StateError('Local save failed');
    }
    if (!await _prefs.setBool(_kDone, true)) {
      throw StateError('Local save failed');
    }
  }

  Future<void> reset() async {
    await _prefs.remove(_kDone);
    await _prefs.remove(_kProfile);
    await _prefs.remove(_kCapabilities);
    await _prefs.remove(_kModelChoice);
    await _prefs.remove(_kWifiOnly);
  }
}
