import 'package:flutter_conversation/features/chat/domain/entities/message.dart';

import '../../domain/repositories/message_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  // TODO: Use remote datasource
  final List<Message> _messages = [];

  @override
  Future<List<Message>> getMessages() async => List.unmodifiable(_messages);

  @override
    Future<void> sendMessage(Message message) async => _messages.add(message);
}
