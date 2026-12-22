// Use case: one business action, one class.
//
// It usually corresponds to a repository method, but not always.
// One use case can have many corresponding methods or repositories, and vice versa.
// And there are cases where both don't correspond.
//
// Use cases handles business logic,
// repositories store and access data.
import '../repositories/message_repository.dart';
import '../exceptions/message_exception.dart';
import '../entities/message.dart';

class SendMessage {
  SendMessage(this._messageRepository, this._generateId);

  final ChatRepository _messageRepository;
  final String Function() _generateId;

  Future<void> call({
    required String text,
    required String senderId,
    required String conversationId,
  }) {
    final content = text.trim();

    if (content.isEmpty) throw EmptyMessageException();

    final message = Message(
      id: _generateId(),
      text: content,
      senderId: senderId,
      conversationId: conversationId,
      sentAt: DateTime.now(),
    );

    return _messageRepository.sendMessage(message);
  }
}
