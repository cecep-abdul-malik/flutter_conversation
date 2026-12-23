import '../repositories/message_repository.dart';
import '../entities/message.dart';

class GetMessages {
  GetMessages(this._chatRepository);

  final ChatRepository _chatRepository;

  Future<List<Message>> call() async {
    final messages = await _chatRepository.getMessages();
    return [...messages]..sort((a, b) => a.sentAt.compareTo(b.sentAt));
  }
}
