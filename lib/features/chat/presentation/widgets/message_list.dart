import 'package:material_ui/material_ui.dart';

import '../../domain/message.dart';
import 'message_bubble.dart';

class MessageList extends StatelessWidget {
  const MessageList({super.key, required this.messages});

  final List<Message> messages;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return const Center(child: Text('Mulai percakapan'));
    }

    // reverse: true membuat daftar menempel di bawah, jadi pesan baru dan
    // teks yang sedang di-stream otomatis terlihat tanpa ScrollController.
    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[messages.length - 1 - index];
        return MessageBubble(key: ValueKey(message.id), message: message);
      },
    );
  }
}
