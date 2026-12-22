import 'package:material_ui/material_ui.dart';

import 'protocol/envelope.dart';
import 'screens/gamepad_screen.dart';

/// Корневой виджет приложения-контроллера.
class ControllerApp extends StatelessWidget {
  const ControllerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '4party controller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      // Пока стартуем сразу на геймпаде в отладочной обёртке — удобно
      // проверять ввод в Chrome. Маршрутизацию (connect → lobby → gamepad)
      // подключим вместе с транспортным слоем.
      home: const GamepadDebugHarness(),
    );
  }
}

/// Обёртка для ручной проверки: показывает геймпад и журнал последних событий ввода.
class GamepadDebugHarness extends StatefulWidget {
  const GamepadDebugHarness({super.key});

  @override
  State<GamepadDebugHarness> createState() => _GamepadDebugHarnessState();
}

class _GamepadDebugHarnessState extends State<GamepadDebugHarness> {
  final List<String> _log = [];

  void _onInput(Envelope e) {
    debugPrint(e.encode());
    setState(() {
      _log.insert(0, e.encode());
      if (_log.length > 6) _log.removeLast();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GamepadScreen(onInput: _onInput),
        Positioned(
          left: 8,
          bottom: 8,
          child: IgnorePointer(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final line in _log)
                    Text(line,
                        style: const TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 11,
                            fontFamily: 'monospace')),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
