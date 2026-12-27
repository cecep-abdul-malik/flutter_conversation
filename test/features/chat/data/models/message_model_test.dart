import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_conversation/features/chat/data/models/message_model.dart';

void main() {
  test('MessageModel.fromJson + .toEntity', () {
    const json = {
      'id': '1',
      'conversation': '8',
      'sender': '3',
      'text': 'Halo',
      'sentAt': '2026-12-18T09:00:00Z',
    };

    final model = MessageModel.fromJson(json);
    final message = model.toEntity();

    debugPrint(message.toString());
    expect(message.sentAt, DateTime.utc(2026, 12, 18, 9));
  });
}
