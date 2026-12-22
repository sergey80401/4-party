import 'package:material_ui/material_ui.dart';

/// Экран подключения: сканирование QR-кода хоста.
/// Заглушка — логика сканера и signaling будет добавлена на следующем шаге.
class ConnectScreen extends StatelessWidget {
  const ConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Подключение')),
      body: const Center(
        child: Text('Здесь будет сканер QR-кода'),
      ),
    );
  }
}
