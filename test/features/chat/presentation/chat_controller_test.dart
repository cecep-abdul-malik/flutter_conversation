import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_conversation/features/chat/chat_providers.dart';
import 'package:flutter_conversation/features/chat/data/lorem_chat_service.dart';
import 'package:flutter_conversation/features/chat/domain/chat_service.dart';
import 'package:flutter_conversation/features/chat/domain/message.dart';
import 'package:flutter_conversation/features/chat/presentation/chat_controller.dart';

/// Service yang delta-nya dikendalikan manual oleh tes.
class _FakeChatService implements ChatService {
  final controller = StreamController<String>();

  @override
  Stream<String> reply(List<Message> history) => controller.stream;
}

ProviderContainer _makeContainer(ChatService service) {
  final container = ProviderContainer(
    overrides: [chatServiceProvider.overrideWithValue(service)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('send menambah pesan pengguna dan pesan asisten yang terisi', () async {
    final container = _makeContainer(
      LoremChatService(minDelay: Duration.zero, maxDelay: Duration.zero),
    );
    final controller = container.read(chatControllerProvider.notifier);

    await controller.send('Halo');

    final state = container.read(chatControllerProvider);
    expect(
      state.messages.map((m) => m.role),
      [MessageRole.user, MessageRole.assistant],
    );
    expect(state.messages.first.text, 'Halo');
    expect(state.messages.last.text, isNotEmpty);
    expect(state.isGenerating, isFalse);
  });

  test('input kosong atau spasi saja diabaikan', () async {
    final container = _makeContainer(_FakeChatService());
    final controller = container.read(chatControllerProvider.notifier);

    await controller.send('   ');

    expect(container.read(chatControllerProvider).messages, isEmpty);
  });

  test('send saat masih generate diabaikan', () async {
    final container = _makeContainer(_FakeChatService());
    final controller = container.read(chatControllerProvider.notifier);

    final first = controller.send('satu');
    await controller.send('dua'); // langsung kembali, tidak menambah pesan

    expect(container.read(chatControllerProvider).messages.length, 2);

    controller.stop();
    await first;
  });

  test('delta ditambahkan bertahap dan stop mempertahankan teks', () async {
    final fake = _FakeChatService();
    final container = _makeContainer(fake);
    final controller = container.read(chatControllerProvider.notifier);

    final future = controller.send('Halo');
    expect(container.read(chatControllerProvider).isGenerating, isTrue);

    fake.controller.add('Lorem');
    await pumpEventQueue();
    expect(container.read(chatControllerProvider).messages.last.text, 'Lorem');

    controller.stop();
    await future;

    fake.controller.add(' ipsum'); // sudah dihentikan, harus diabaikan
    await pumpEventQueue();

    final state = container.read(chatControllerProvider);
    expect(state.messages.last.text, 'Lorem');
    expect(state.isGenerating, isFalse);
  });
}
