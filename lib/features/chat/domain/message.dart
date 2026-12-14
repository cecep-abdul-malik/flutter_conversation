enum MessageRole { user, assistant }

class Message {
  const Message({
    required this.id,
    required this.role,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final MessageRole role;
  final String text;
  final DateTime createdAt;

  Message copyWith({String? text}) => Message(
        id: id,
        role: role,
        text: text ?? this.text,
        createdAt: createdAt,
      );
}
