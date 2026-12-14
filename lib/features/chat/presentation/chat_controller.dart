import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../chat_providers.dart';
import '../domain/message.dart';

class ChatState {
  const ChatState({this.messages = const [], this.isGenerating = false});

  final List<Message> messages;
  final bool isGenerating;

  ChatState copyWith({List<Message>? messages, bool? isGenerating}) =>
      ChatState(
        messages: messages ?? this.messages,
        isGenerating: isGenerating ?? this.isGenerating,
      );
}

class ChatController extends Notifier<ChatState> {
  StreamSubscription<String>? _subscription;
  Completer<void>? _done;
  int _idCounter = 0;

  @override
  ChatState build() {
    ref.onDispose(() => _subscription?.cancel());
    return const ChatState();
  }

  /// Kirim pesan pengguna lalu stream balasan asisten ke state.
  /// Future selesai saat balasan tuntas atau dihentikan lewat [stop].
  Future<void> send(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.isGenerating) return Future.value();

    final now = DateTime.now();
    final userMessage = Message(
      id: _nextId(),
      role: MessageRole.user,
      text: trimmed,
      createdAt: now,
    );
    final assistantMessage = Message(
      id: _nextId(),
      role: MessageRole.assistant,
      text: '',
      createdAt: now,
    );

    final history = [...state.messages, userMessage];
    state = state.copyWith(
      messages: [...history, assistantMessage],
      isGenerating: true,
    );

    _done = Completer<void>();
    _subscription = ref.read(chatServiceProvider).reply(history).listen(
          (delta) => _append(assistantMessage.id, delta),
          onDone: _finish,
          onError: (Object error, StackTrace stack) => _finish(),
          cancelOnError: true,
        );
    return _done!.future;
  }

  /// Hentikan generate yang sedang berjalan; teks yang sudah masuk dipertahankan.
  void stop() {
    if (!state.isGenerating) return;
    _subscription?.cancel();
    _finish();
  }

  void _append(String id, String delta) {
    state = state.copyWith(
      messages: [
        for (final m in state.messages)
          m.id == id ? m.copyWith(text: m.text + delta) : m,
      ],
    );
  }

  void _finish() {
    _subscription = null;
    state = state.copyWith(isGenerating: false);
    final done = _done;
    _done = null;
    if (done != null && !done.isCompleted) done.complete();
  }

  // ID sementara untuk state di memori; drift akan memberi ID asli nanti.
  String _nextId() => 'm${_idCounter++}';
}

final chatControllerProvider =
    NotifierProvider<ChatController, ChatState>(ChatController.new);
