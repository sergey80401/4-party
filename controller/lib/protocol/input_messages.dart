import 'gamepad.dart';
import 'envelope.dart';

/// Типы сообщений ввода (C→H). См. docs/architecture/protocol.md, раздел 5.
abstract final class InputType {
  static const button = 'input.button';
  static const dpad = 'input.dpad';
  static const stick = 'input.stick';
}

/// Фабрики конвертов ввода. `seq` проставляет транспортный слой при отправке.
abstract final class InputMessages {
  /// `input.button` — нажатие/отпускание кнопки (edge-событие). Канал `control`.
  static Envelope button(GamepadButton btn, {required bool pressed}) => Envelope(
        type: InputType.button,
        data: {'id': btn.wire, 'pressed': pressed},
      );

  /// `input.dpad` — крестовина. Канал `control`.
  static Envelope dpad(DpadDirection dir) => Envelope(
        type: InputType.dpad,
        data: {'dir': dir.wire},
      );

  /// `input.stick` — левый аналог, компоненты в диапазоне [-1, 1]. Канал `input`.
  static Envelope stick({required double x, required double y}) => Envelope(
        type: InputType.stick,
        data: {'id': kLeftStickId, 'x': x, 'y': y},
      );
}
