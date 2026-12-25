import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../data/repositories/chat_repository_impl.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import '../../domain/usecases/get_messages.dart';
import '../../domain/usecases/send_message.dart';

part 'message_providers.g.dart';

@Riverpod(keepAlive: true)
ChatRepository chatRepository(Ref ref) => ChatRepositoryImpl();

@riverpod
GetMessages getMessages(Ref ref) =>
    GetMessages(ref.watch(chatRepositoryProvider));
// Use watch in case it has changing dependencies (e.g. user session).
// watch has zero cost.
// One simple rule: in dependency declaration, use watch; in event handler, use read.

@riverpod
SendMessage sendMessage(Ref ref) =>
    SendMessage(ref.watch(chatRepositoryProvider), const Uuid().v7);

@riverpod
class MessageList extends _$MessageList {
  @override
  Future<List<Message>> build() => ref.watch(getMessagesProvider)();

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(getMessagesProvider)());
  }

  Future<void> send({
    required String text,
    required String conversationId,
    required String senderId,
  }) async {
    await ref.read(sendMessageProvider)(text: text, conversationId: conversationId, senderId: senderId);
    if (!ref.mounted) return;
    state = AsyncData(await ref.read(getMessagesProvider)());
  }
}
