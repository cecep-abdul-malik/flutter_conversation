import 'package:flutter_conversation/features/chat/domain/entities/message.dart';
import 'package:flutter_conversation/features/chat/domain/repositories/message_repository.dart';
import 'package:flutter_conversation/features/chat/domain/usecases/get_messages.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockChatRepository extends Mock implements ChatRepository {
  @override
  Future<List<Message>> getMessages() async {
    return [
      Message(
        sentAt: DateTime.utc(2026, 12, 24),
        id: '',
        text: '',
        senderId: '',
        conversationId: '',
      ),
      Message(
        sentAt: DateTime.utc(2026, 12, 23),
        id: '',
        text: '',
        senderId: '',
        conversationId: '',
      ),
    ];
  }
}

void main() {
  late final MockChatRepository repository;
  late final GetMessages getMessages;

  setUp(() {
    repository = MockChatRepository();
    getMessages = GetMessages(repository);
  });

  test('messages sorted correctly', () async {
    final repoMessages = await repository.getMessages();
    expect(repoMessages[0].sentAt.isAfter(repoMessages[1].sentAt), isTrue);
    final usecaseMessages = await getMessages();
    expect(usecaseMessages[0].sentAt.isBefore(usecaseMessages[1].sentAt), isTrue);
  });
}
