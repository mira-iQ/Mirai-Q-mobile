/// The three operating modes from the product docs (section 5).
enum LearningMode { fullLocalAi, offlineLearning, connectedAi }

class DeviceCapabilities {
  const DeviceCapabilities({
    required this.platformName,
    required this.osVersion,
    required this.cpuCores,
    required this.nativeRuntimeAvailable,
    required this.modelReady,
    required this.checkedAt,
  });

  factory DeviceCapabilities.unknown() => DeviceCapabilities(
        platformName: 'Unknown',
        osVersion: '',
        cpuCores: 0,
        nativeRuntimeAvailable: false,
        modelReady: false,
        checkedAt: DateTime.now(),
      );

  final String platformName;
  final String osVersion;
  final int cpuCores;
  final bool nativeRuntimeAvailable;
  final bool modelReady;
  final DateTime checkedAt;

  /// Mode A needs a runtime and a downloaded model. Everything else is
  /// Mode B, which is a full experience and never an error state.
  LearningMode get mode => (nativeRuntimeAvailable && modelReady)
      ? LearningMode.fullLocalAi
      : LearningMode.offlineLearning;

  Map<String, dynamic> toJson() => {
        'platformName': platformName,
        'osVersion': osVersion,
        'cpuCores': cpuCores,
        'nativeRuntimeAvailable': nativeRuntimeAvailable,
        'modelReady': modelReady,
        'checkedAt': checkedAt.toIso8601String(),
      };

  static DeviceCapabilities? fromJson(Map<String, dynamic> json) {
    try {
      return DeviceCapabilities(
        platformName: json['platformName'] as String? ?? 'Unknown',
        osVersion: json['osVersion'] as String? ?? '',
        cpuCores: json['cpuCores'] as int? ?? 0,
        nativeRuntimeAvailable: json['nativeRuntimeAvailable'] as bool? ?? false,
        modelReady: json['modelReady'] as bool? ?? false,
        checkedAt: DateTime.tryParse(json['checkedAt'] as String? ?? '') ??
            DateTime.now(),
      );
    } catch (_) {
      return null;
    }
  }
}

String modeTitle(LearningMode mode) {
  switch (mode) {
    case LearningMode.fullLocalAi:
      return 'Full local AI';
    case LearningMode.offlineLearning:
      return 'Offline learning';
    case LearningMode.connectedAi:
      return 'Connected AI';
  }
}
