import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/lorem_chat_service.dart';
import 'domain/chat_service.dart';

/// Satu-satunya tempat implementasi konkret ChatService dipilih.
/// Untuk beralih ke API sungguhan, ganti isi provider ini saja.
final chatServiceProvider = Provider<ChatService>((ref) => LoremChatService());
