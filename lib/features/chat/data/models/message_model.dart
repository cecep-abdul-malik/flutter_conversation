import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/message.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

 @freezed
abstract class MessageModel with _$MessageModel {
  const MessageModel._();

  const factory MessageModel({
    required String id,
    required String text,
    @JsonKey(name: 'sender_id') required String senderId,
    @JsonKey(name: 'conversation_id') required String conversationId,
    @JsonKey(name: 'sent_at') required DateTime sentAt,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);
  Message toEntity() => Message(id: id, text: text, senderId: senderId, conversationId: conversationId, sentAt: sentAt);
}
