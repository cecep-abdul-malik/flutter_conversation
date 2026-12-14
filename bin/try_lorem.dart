import 'dart:io';
import 'package:flutter_conversation/features/chat/data/lorem_chat_service.dart';

Future<void> main() async {
  await for (final chunk in LoremChatService().reply([])) {
    stdout.write(chunk);
  }
  stdout.writeln();
}
