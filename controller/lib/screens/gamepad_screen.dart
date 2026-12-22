import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../protocol/envelope.dart';
import '../protocol/gamepad.dart';
import '../protocol/input_messages.dart';
import '../widgets/action_button.dart';
import '../widgets/analog_stick.dart';
import '../widgets/dpad.dart';

/// Экран универсального геймпада (раскладка v1).
/// Слева — крестовина и стик, справа — лицевые кнопки A/B/X/Y.
/// Каждое действие пользователя превращается в [Envelope] и уходит в [onInput].
class GamepadScreen extends StatefulWidget {
  const GamepadScreen({super.key, required this.onInput});

  /// Колбэк отправки ввода (в транспортный слой; пока — в отладочный лог).
  final ValueChanged<Envelope> onInput;

  @override
  State<GamepadScreen> createState() => _GamepadScreenState();
}

class _GamepadScreenState extends State<GamepadScreen> {
  @override
  void initState() {
    super.initState();
    // Геймпад — только ландшафт.
    SystemChrome.setPreferredOrientations(
      [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight],
    );
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _button(GamepadButton btn, bool pressed) =>
      widget.onInput(InputMessages.button(btn, pressed: pressed));

  /// Лицевые кнопки ромбом (как на Xbox): Y сверху, X слева, B справа, A снизу.
  Widget _faceButtons() {
    const d = 144.0;
    const b = 54.0;
    Widget at(double left, double top, Widget c) =>
        Positioned(left: left, top: top, child: c);
    ActionButton btn(GamepadButton g, String label, Color color) => ActionButton(
          label: label,
          color: color,
          size: b,
          onDown: () => _button(g, true),
          onUp: () => _button(g, false),
        );
    return SizedBox(
      width: d,
      height: d,
      child: Stack(
        children: [
          at((d - b) / 2, 0, btn(GamepadButton.y, 'Y', Colors.amber.shade700)),
          at(0, (d - b) / 2, btn(GamepadButton.x, 'X', Colors.blue.shade600)),
          at(d - b, (d - b) / 2, btn(GamepadButton.b, 'B', Colors.red.shade600)),
          at((d - b) / 2, d - b, btn(GamepadButton.a, 'A', Colors.green.shade600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C20),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Слева по диагонали: крестовина сверху-слева, стик снизу-справа
              SizedBox(
                width: 280,
                height: 260,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: Dpad(
                        size: 140,
                        onChanged: (d) =>
                            widget.onInput(InputMessages.dpad(d)),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: AnalogStick(
                        size: 140,
                        onChanged: (x, y) =>
                            widget.onInput(InputMessages.stick(x: x, y: y)),
                      ),
                    ),
                  ],
                ),
              ),
              // Справа: лицевые кнопки (чуть левее за счёт правого отступа)
              Padding(
                padding: const EdgeInsets.only(right: 40),
                child: _faceButtons(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
