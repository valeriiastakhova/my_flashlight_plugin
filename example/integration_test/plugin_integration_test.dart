import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('toggle flashlight handles platform response', (tester) async {
    try {
      final result = await MyFlashlightPlugin.toggle();
      expect(result, isA<bool>());
    } on FlashlightException catch (e) {
      expect(e.message, isNotEmpty);
    }
  });
}
