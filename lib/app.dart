import 'package:flutter_conversation/features/chat/presentation/screens/chat_screen.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      themeMode: ThemeMode.dark,
      home: ChatScreen(),
    );
  }
}
