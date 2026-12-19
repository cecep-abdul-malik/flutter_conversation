// Pure Dart data definition, without external package import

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
class Message {
  final String id;
  final String text;
  final String userId;
  final DateTime createdAt;

  Message({
    required this.id,
    required this.text,
    required this.userId,
    required this.createdAt,
  });

  // Update with copying
  Message copyWith(String? text) => Message(
    id: id,
    text: text ?? this.text,
    userId: userId,
    createdAt: createdAt,
    // Why making `text` nullable? we don't update unless we have the new text, right?
    // Well in cases where copyWith only has one paramater, it doesn't make sense.
    // However, where copyWith has more than one paramater (as is likely for other entities),
    // making paramaters nullable is useful so when calling, we can fill only some
    // arguments, and don't have to fill all of them.
    // Here I keep `text` nullable for uniformity with other entities' copyWith's.
    // Also in case I add another paramater later.
  );
}
