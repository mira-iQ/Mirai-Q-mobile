import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

import '../../domain/device_capabilities.dart';
import '../config/model_offer.dart';

abstract class CapabilityProbe {
  Future<DeviceCapabilities> run();
}

/// Reports only what the platform can tell us. It never claims that a model
/// will run: that is proven by a real load test in a later phase.
class PlatformCapabilityProbe implements CapabilityProbe {
  PlatformCapabilityProbe({this.minimumDuration = const Duration(milliseconds: 500)});

  /// Keeps the loading state visible long enough to be read.
  final Duration minimumDuration;

  @override
  Future<DeviceCapabilities> run() async {
    final started = DateTime.now();
    DeviceCapabilities result;
    try {
      if (kIsWeb) {
        result = DeviceCapabilities(
          platformName: 'Web browser',
          osVersion: '',
          cpuCores: 0,
          nativeRuntimeAvailable: false,
          modelReady: false,
          checkedAt: DateTime.now(),
        );
      } else {
        result = DeviceCapabilities(
          platformName: _platformName(),
          osVersion: Platform.operatingSystemVersion,
          cpuCores: Platform.numberOfProcessors,
          nativeRuntimeAvailable: kNativeRuntimeIntegrated,
          modelReady: false,
          checkedAt: DateTime.now(),
        );
      }
    } catch (_) {
      // Probe failure defaults to offline learning mode (docs, section 12).
      result = DeviceCapabilities.unknown();
    }
    final elapsed = DateTime.now().difference(started);
    if (elapsed < minimumDuration) {
      await Future<void>.delayed(minimumDuration - elapsed);
    }
    return result;
  }

  String _platformName() {
    if (Platform.isAndroid) return 'Android';
    if (Platform.isIOS) return 'iPhone or iPad';
    if (Platform.isWindows) return 'Windows';
    if (Platform.isMacOS) return 'Mac';
    if (Platform.isLinux) return 'Linux';
    return 'Unknown';
  }
}
