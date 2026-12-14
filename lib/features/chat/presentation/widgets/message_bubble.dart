import 'package:material_ui/material_ui.dart';

import '../../domain/message.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUser = message.role == MessageRole.user;
    // Pesan asisten yang belum menerima delta pertama.
    final text = message.text.isEmpty ? '…' : message.text;

    if (!isUser) {
      // Balasan asisten tanpa gelembung, seperti di aplikasi Claude.
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: SelectableText(text, style: theme.textTheme.bodyLarge),
      );
    }

    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
          ),
          child: SelectableText(text, style: theme.textTheme.bodyLarge),
        ),
      ),
    );
  }
}
