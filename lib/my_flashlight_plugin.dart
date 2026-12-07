import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class FlashlightException implements Exception {
  final String message;
  const FlashlightException(this.message);

  @override
  String toString() => message;
}

class MyFlashlightPlugin {
  static const MethodChannel _channel = MethodChannel('my_flashlight_plugin');

  static Future<bool> toggle() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      throw const FlashlightException(
        'Керування апаратним ліхтариком підтримується лише на пристроях Android.',
      );
    }

    try {
      final isOn = await _channel.invokeMethod<bool>('toggle');
      return isOn ?? false;
    } on PlatformException catch (e) {
      throw FlashlightException(
        e.message ?? 'Не вдалося увімкнути ліхтарик на цьому пристрої.',
      );
    } on MissingPluginException {
      throw const FlashlightException(
        'Нативний плагін ліхтарика недоступний на поточній платформі.',
      );
    }
  }
}
