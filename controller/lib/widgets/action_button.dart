import 'package:material_ui/material_ui.dart';

/// Круглая нажимаемая кнопка геймпада. Эмитит [onDown]/[onUp] по pointer-событиям,
/// поэтому несколько кнопок можно удерживать одновременно (мультитач).
class ActionButton extends StatefulWidget {
  const ActionButton({
    super.key,
    required this.label,
    required this.color,
    required this.onDown,
    required this.onUp,
    this.size = 64,
    this.labelStyle,
  });

  final String label;
  final Color color;
  final double size;
  final TextStyle? labelStyle;
  final VoidCallback onDown;
  final VoidCallback onUp;

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  bool _pressed = false;

  void _down(_) {
    if (_pressed) return;
    setState(() => _pressed = true);
    widget.onDown();
  }

  void _up(_) {
    if (!_pressed) return;
    setState(() => _pressed = false);
    widget.onUp();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: _down,
      onPointerUp: _up,
      onPointerCancel: _up,
      child: AnimatedScale(
        scale: _pressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 60),
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: _pressed ? widget.color : widget.color.withValues(alpha: 0.75),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 2),
          ),
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: widget.labelStyle ??
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
          ),
        ),
      ),
    );
  }
}
