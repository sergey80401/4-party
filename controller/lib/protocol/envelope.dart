import 'dart:convert';

/// Конверт сообщения протокола хост ↔ контроллер.
/// См. docs/architecture/protocol.md — «Конверт сообщения».
///
/// ```json
/// { "t": "input.button", "seq": 42, "ts": 1699999999123, "d": { "id": "a", "pressed": true } }
/// ```
class Envelope {
  const Envelope({
    required this.type,
    required this.data,
    this.seq,
    this.ts,
  });

  /// Тип сообщения (неймспейс.тип), напр. `input.button`.
  final String type;

  /// Полезная нагрузка. Может быть пустой картой.
  final Map<String, dynamic> data;

  /// Монотонный счётчик отправителя (для unreliable-канала — отбрасывать устаревшие).
  final int? seq;

  /// Время отправки, мс (epoch). Нужно для latency/motion.
  final int? ts;

  Map<String, dynamic> toJson() => {
        't': type,
        'd': data,
        if (seq != null) 'seq': seq,
        if (ts != null) 'ts': ts,
      };

  /// Готовая к отправке в data channel строка.
  String encode() => jsonEncode(toJson());

  factory Envelope.fromJson(Map<String, dynamic> json) => Envelope(
        type: json['t'] as String,
        data: (json['d'] as Map?)?.cast<String, dynamic>() ?? const {},
        seq: json['seq'] as int?,
        ts: json['ts'] as int?,
      );

  static Envelope decode(String raw) =>
      Envelope.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  @override
  String toString() => encode();
}
