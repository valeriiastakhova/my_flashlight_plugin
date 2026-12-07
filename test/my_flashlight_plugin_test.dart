import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';

void main() {
  test('throws FlashlightException on non-Android platform', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await expectLater(
      MyFlashlightPlugin.toggle(),
      throwsA(isA<FlashlightException>()),
    );
    debugDefaultTargetPlatformOverride = null;
  });
}
