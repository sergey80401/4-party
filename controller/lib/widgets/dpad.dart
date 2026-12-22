import 'package:material_ui/material_ui.dart';

import '../protocol/gamepad.dart';

/// Крестовина (D-pad). Эмитит [onChanged] с текущим направлением:
/// конкретное направление при нажатии, [DpadDirection.none] при отпускании.
///
/// В v1 поддерживается одно активное направление за раз.
class Dpad extends StatefulWidget {
  const Dpad({
    super.key,
    required this.onChanged,
    this.size = 180,
  });

  final ValueChanged<DpadDirection> onChanged;
  final double size;

  @override
  State<Dpad> createState() => _DpadState();
}

class _DpadState extends State<Dpad> {
  DpadDirection _active = DpadDirection.none;

  void _press(DpadDirection dir) {
    if (_active == dir) return;
    setState(() => _active = dir);
    widget.onChanged(dir);
  }

  void _release() {
    if (_active == DpadDirection.none) return;
    setState(() => _active = DpadDirection.none);
    widget.onChanged(DpadDirection.none);
  }

  Widget _arrow(DpadDirection dir, IconData icon) {
    final pressed = _active == dir;
    return Listener(
      onPointerDown: (_) => _press(dir),
      onPointerUp: (_) => _release(),
      onPointerCancel: (_) => _release(),
      child: Container(
        color: pressed
            ? Colors.white.withValues(alpha: 0.35)
            : Colors.white.withValues(alpha: 0.12),
        alignment: Alignment.center,
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _gap() => const SizedBox.shrink();

  @override
  Widget build(BuildContext context) {
    final cell = widget.size / 3;
    Widget sized(Widget c) => SizedBox(width: cell, height: cell, child: c);

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [
            sized(_gap()),
            sized(_arrow(DpadDirection.up, Icons.keyboard_arrow_up)),
            sized(_gap()),
          ]),
          Row(children: [
            sized(_arrow(DpadDirection.left, Icons.keyboard_arrow_left)),
            sized(Container(color: Colors.white.withValues(alpha: 0.12))),
            sized(_arrow(DpadDirection.right, Icons.keyboard_arrow_right)),
          ]),
          Row(children: [
            sized(_gap()),
            sized(_arrow(DpadDirection.down, Icons.keyboard_arrow_down)),
            sized(_gap()),
          ]),
        ],
      ),
    );
  }
}
