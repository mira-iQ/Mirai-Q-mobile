import 'package:flutter_test/flutter_test.dart';
import 'package:mirai_q/app/app.dart';
import 'package:mirai_q/core/config/model_offer.dart';
import 'package:mirai_q/core/device/capability_probe.dart';
import 'package:mirai_q/core/storage/profile_store.dart';
import 'package:mirai_q/domain/device_capabilities.dart';
import 'package:mirai_q/domain/learner_profile.dart';
import 'package:mirai_q/features/onboarding/onboarding_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeProbe implements CapabilityProbe {
  @override
  Future<DeviceCapabilities> run() async => DeviceCapabilities.unknown();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('first launch shows the welcome page', (tester) async {
    final store = await ProfileStore.open();
    await tester.pumpWidget(MiraiQApp(store: store));
    await tester.pumpAndSettle();

    expect(find.textContaining('Learn anywhere'), findsOneWidget);
    expect(find.text('Set up my profile'), findsOneWidget);
  });

  testWidgets('welcome leads to the profile step', (tester) async {
    final store = await ProfileStore.open();
    await tester.pumpWidget(MiraiQApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Set up my profile'));
    await tester.pumpAndSettle();

    expect(find.text('Tell us about you'), findsOneWidget);
  });

  test('profile needs name, level, class and a subject', () async {
    final store = await ProfileStore.open();
    final c = OnboardingController(store: store, probe: _FakeProbe());
    expect(c.profileValid, isFalse);
    c.setName('Amina');
    c.setLevel(EducationLevel.junior);
    c.setGrade('JSS 2');
    expect(c.profileValid, isFalse);
    c.toggleSubject('math');
    expect(c.profileValid, isTrue);
    c.setLevel(EducationLevel.senior);
    expect(c.grade, isNull);
    expect(c.profileValid, isFalse);
  });

  test('onboarding saves locally and survives a reopen', () async {
    final store = await ProfileStore.open();
    expect(store.onboardingComplete, isFalse);

    final c = OnboardingController(store: store, probe: _FakeProbe());
    c.setName('Amina');
    c.setLevel(EducationLevel.junior);
    c.setGrade('JSS 3');
    c.toggleSubject('math');
    c.setModelChoice(ModelChoice.skip);

    expect(await c.save(), isTrue);

    final reopened = await ProfileStore.open();
    expect(reopened.onboardingComplete, isTrue);
    expect(reopened.profile?.displayName, 'Amina');
    expect(reopened.profile?.grade, 'JSS 3');
    expect(reopened.modelChoice, ModelChoice.skip);
  });
}
