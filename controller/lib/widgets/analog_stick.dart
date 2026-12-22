import 'package:material_ui/material_ui.dart';

/// Левый аналоговый стик. Эмитит [onChanged] с нормализованными компонентами:
/// x вправо = +1, y вверх = +1, диапазон [-1, 1]. При отпускании возвращается
/// в центр и эмитит (0, 0).
class AnalogStick extends StatefulWidget {
  const AnalogStick({
    super.key,
    required this.onChanged,
    this.size = 180,
  });

  /// Вызывается с (x, y) при каждом изменении положения.
  final void Function(double x, double y) onChanged;
  final double size;

  @override
  State<AnalogStick> createState() => _AnalogStickState();
}

class _AnalogStickState extends State<AnalogStick> {
  /// Смещение кнобa от центра в пикселях (в пределах радиуса).
  Offset _knob = Offset.zero;

  double get _radius => widget.size / 2;
  double get _knobSize => widget.size * 0.4;

  /// Максимальный ход центра кнобa: ограничен так, чтобы кноб целиком оставался
  /// внутри базы (иначе на краю его половина обрезалась бы).
  double get _maxTravel => _radius - _knobSize / 2;

  void _update(Offset localPos) {
    final center = Offset(_radius, _radius);
    var delta = localPos - center;
    if (delta.distance > _maxTravel) {
      delta = Offset.fromDirection(delta.direction, _maxTravel);
    }
    setState(() => _knob = delta);
    // Нормируем по _maxTravel: крайнее положение всё равно даёт ±1.
    // y инвертируем: на экране вниз положителен, в геймпаде вверх = +1.
    widget.onChanged(delta.dx / _maxTravel, -delta.dy / _maxTravel);
  }

  void _reset() {
    if (_knob == Offset.zero) return;
    setState(() => _knob = Offset.zero);
    widget.onChanged(0, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (e) => _update(e.localPosition),
      onPointerMove: (e) => _update(e.localPosition),
      onPointerUp: (_) => _reset(),
      onPointerCancel: (_) => _reset(),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 2),
        ),
        child: Stack(
          children: [
            Positioned(
              left: _radius - _knobSize / 2 + _knob.dx,
              top: _radius - _knobSize / 2 + _knob.dy,
              child: Container(
                width: _knobSize,
                height: _knobSize,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.8),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
