import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import 'data/repositories/chat_repository_impl.dart';
import 'domain/repositories/message_repository.dart';
import 'domain/usecases/get_messages.dart';
import 'domain/usecases/send_message.dart';

part 'chat_providers.g.dart';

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
