/// Фиксированная раскладка универсального контроллера (см. docs/architecture/protocol.md, раздел 4).
///
/// Набор `id` — зафиксированный словарь. Расширение раскладки = новая версия протокола.
library;

/// Кнопки геймпада. `wire` — идентификатор, уходящий в сообщениях `input.button`.
enum GamepadButton {
  a('a'),
  b('b'),
  x('x'),
  y('y'),
  lb('lb'),
  rb('rb'),
  start('start'),
  select('select'),
  l3('l3');

  const GamepadButton(this.wire);

  /// Идентификатор контрола в протоколе.
  final String wire;
}

/// Направление крестовины. `none` — всё отпущено.
enum DpadDirection {
  up('up'),
  down('down'),
  left('left'),
  right('right'),
  none('none');

  const DpadDirection(this.wire);

  final String wire;
}

/// Идентификатор левого аналогового стика (единственный стик в раскладке v1).
const String kLeftStickId = 'lstick';
