import 'package:flutter_conversation/core/error/result.dart';

enum EmailInvalidity { empty, invalidFormat }

final class Email {
  Email._(this.value);

  final String value;
  static final _pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static EmailInvalidity? validate(String input) {
    final trimmed = input.trim();
    if (trimmed == '') return EmailInvalidity.empty;
    if (!_pattern.hasMatch(trimmed)) {
      return EmailInvalidity.invalidFormat;
    }
    return null;
  }

  static Result<Email, EmailInvalidity> create(String input) {
    final invalidity = validate(input);
    if (invalidity != null) return Err(invalidity);
    return Ok(Email._(input));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Email && value == other.value;

  @override
  int get hashCode => value.hashCode;
}


typedef EmailOk = Ok<Email, Object>;
typedef EmailErr = Err<Object, EmailInvalidity>;
