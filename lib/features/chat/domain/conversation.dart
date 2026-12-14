import 'message.dart';

class Conversation {
  const Conversation({
    required this.id,
    required this.title,
    required this.createdAt,
    this.messages = const [],
  });

  final String id;
  final String title;
  final DateTime createdAt;
  final List<Message> messages;

  Conversation copyWith({String? title, List<Message>? messages}) =>
      Conversation(
        id: id,
        title: title ?? this.title,
        createdAt: createdAt,
        messages: messages ?? this.messages,
      );
}
