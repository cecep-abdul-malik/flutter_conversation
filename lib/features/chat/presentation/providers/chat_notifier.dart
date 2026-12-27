import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/message.dart';
import '../../chat_providers.dart';

part 'chat_notifier.g.dart';

@riverpod
class ChatNotifier extends _$ChatNotifier {
  @override
  Future<List<Message>> build(String conversationId) =>
      ref.watch(getMessagesProvider)();

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(getMessagesProvider)());
  }

  Future<void> send(String text) async {
    await ref.read(sendMessageProvider)(
      text: text,
      conversationId: conversationId,
    );
    if (!ref.mounted) return;
    state = AsyncData(await ref.read(getMessagesProvider)());
  }
}
