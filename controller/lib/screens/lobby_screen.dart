import 'package:material_ui/material_ui.dart';

/// Экран лобби: имя, цвет, готовность, список игроков.
/// Заглушка — наполним после реализации транспорта и lobby.* сообщений.
class LobbyScreen extends StatelessWidget {
  const LobbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Лобби')),
      body: const Center(
        child: Text('Здесь будет лобби'),
      ),
    );
  }
}
