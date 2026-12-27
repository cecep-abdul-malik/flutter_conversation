import 'package:flutter_conversation/features/chat/presentation/widgets/composer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/chat_notifier.dart';

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key});

  final convId = 'tes';

  Future<bool> _send(BuildContext context, WidgetRef ref, String text) async {
    try {
      await ref.read(chatProvider(convId).notifier).send(text);
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messages = ref.watch(chatProvider(convId));

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: messages.when(
              data: (list) => Text(list.toString()),
              error: (e, _) => Column(
                children: [
                  const Text('Gagal memuat pesan'),
                  TextButton(
                    onPressed: () =>
                        ref.read(chatProvider(convId).notifier).refresh(),
                    child: const Text('Cona lagi'),
                  ),
                ],
              ),
              loading: () => const CircularProgressIndicator(),
            ),
          ),
          SafeArea(
            top: false,
            child: Composer(onSend: (text) => _send(context, ref, text)),
          ),
        ],
      ),
    );
  }
}
