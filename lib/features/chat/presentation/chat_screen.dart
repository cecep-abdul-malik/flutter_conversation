import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'chat_controller.dart';
import 'widgets/composer.dart';
import 'widgets/message_list.dart';

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(chatControllerProvider);
    final controller = ref.read(chatControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Chat AI Caritana mah')),
      body: Column(
        children: [
          Expanded(child: MessageList(messages: state.messages)),
          Composer(
            isGenerating: state.isGenerating,
            onSend: controller.send,
            onStop: controller.stop,
          ),
        ],
      ),
    );
  }
}
