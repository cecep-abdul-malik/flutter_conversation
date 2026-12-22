import '../entities/message.dart';

abstract class MessageRepository {
  Future<List<Message>> getMessages();
  Future<void> saveMessage(Message message);
}
