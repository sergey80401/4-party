// Базовый smoke-тест: приложение собирается и показывает геймпад.

import 'package:flutter_test/flutter_test.dart';

import 'package:controller/app.dart';

void main() {
  testWidgets('Контроллер запускается и рендерит геймпад', (tester) async {
    await tester.pumpWidget(const ControllerApp());

    // Лицевые кнопки раскладки присутствуют.
    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('LB'), findsOneWidget);
    expect(find.text('RB'), findsOneWidget);
  });
}
