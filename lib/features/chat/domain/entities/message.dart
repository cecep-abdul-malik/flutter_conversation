// Pure Dart data definition, without external package import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';

// Make it immutable. Reasons:
// * Riverpod detects changes by new object identity.
// * Changes become explicit and centralized.
// * __Safe to share__:
//   The history passed to ChatService.reply(history) holds the same Message objects as the state.
//   Because they're immutable, the service can't accidentally modify data owned by the notifier.
// * __Can be const__:
//   Final fields allow a const constructor, which enables compile-time canonicalization
//   and makes tests simpler since values never change mid-test.
// * __Easier future features__:
//   With drift, regenerate, or undo, older state snapshots stay intact because
//   nothing is ever mutated in place.
 @freezed
abstract class Message with _$Message {
  const factory Message({
    required String id,
    required String text,
    required String senderId,
    required String conversationId,
    required DateTime sentAt,
  }) = _Message;
}
