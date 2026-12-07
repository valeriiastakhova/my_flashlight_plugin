import 'package:flutter/material.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';

void main() {
  runApp(const MaterialApp(home: FlashlightExampleApp()));
}

class FlashlightExampleApp extends StatefulWidget {
  const FlashlightExampleApp({super.key});

  @override
  State<FlashlightExampleApp> createState() => _FlashlightExampleAppState();
}

class _FlashlightExampleAppState extends State<FlashlightExampleApp> {
  String _status = 'Ліхтарик вимкнено';

  Future<void> _toggle() async {
    try {
      final isOn = await MyFlashlightPlugin.toggle();
      setState(() {
        _status = isOn ? 'Ліхтарик увімкнено' : 'Ліхтарик вимкнено';
      });
    } on FlashlightException catch (e) {
      setState(() => _status = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flashlight Plugin Example')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_status, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _toggle,
                child: const Text('Перемкнути ліхтарик'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
