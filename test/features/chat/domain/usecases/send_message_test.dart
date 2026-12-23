import 'package:flutter_conversation/features/chat/domain/entities/message.dart';
import 'package:flutter_conversation/features/chat/domain/exceptions/message_exception.dart';
import 'package:flutter_conversation/features/chat/domain/repositories/message_repository.dart';
import 'package:flutter_conversation/features/chat/domain/usecases/send_message.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockChatRepository extends Mock implements ChatRepository {
  Message? sent;

  @override
  Future<void> sendMessage(Message message) async {
    sent = message;
  }
}

void main() {
  late MockChatRepository repository;
  late SendMessage sendMessage;
  const messageId = 'id-1';

  setUp(() {
    repository = MockChatRepository();
    sendMessage = SendMessage(repository, () => messageId);
  });

  test('sends trimmed message', () async {
    await sendMessage(text: '   Cuy!   ', senderId: '', conversationId: '');
    expect(repository.sent?.text, 'Cuy!');
  });

  test('rejects empty message', () async {
    await expectLater(
      () => sendMessage(text: '', senderId: '', conversationId: ''),
      throwsA(isA<EmptyMessageException>()),
    );
    expect(repository.sent, null);
  });

  test('id generator called correctly', () async {
    await sendMessage(text: '-', senderId: '', conversationId: '');
    expect(repository.sent?.id, messageId);
  });
}
