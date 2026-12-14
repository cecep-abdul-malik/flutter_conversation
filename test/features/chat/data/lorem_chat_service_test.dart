import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_conversation/features/chat/data/lorem_chat_service.dart';
import 'package:flutter_conversation/features/chat/domain/message.dart';

void main() {
  final service = LoremChatService(
    minDelay: Duration.zero,
    maxDelay: Duration.zero,
  );

  final history = [
    Message(
      id: '1',
      role: MessageRole.user,
      text: 'Halo',
      createdAt: DateTime(2026, 12, 12),
    ),
  ];

  test('menghasilkan teks lorem ipsum secara bertahap', () async {
    final chunks = await service.reply(history).toList();
    final text = chunks.join();

    expect(chunks.length, greaterThan(1));
    expect(text, isNotEmpty);
    expect(text.trimRight(), endsWith('.'));
  });

  test('bisa dihentikan di tengah (stop generate)', () async {
    final chunks = await service.reply(history).take(3).toList();
    expect(chunks.length, 3);
  });
}
