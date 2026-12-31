import 'package:flutter_conversation/core/error/result.dart';
import 'package:flutter_conversation/features/auth/domain/value_objects/email.dart';
import 'package:flutter_test/flutter_test.dart';

const valid = 'abc@mail.com';

void main() {
  test('empty input is not valid', () {
    expect(Email.validate(''), EmailInvalidity.empty);
  });

  test('test invalid email formats', () {
    expect(Email.validate('abc'), EmailInvalidity.invalidFormat);
    expect(Email.validate('abc@'), EmailInvalidity.invalidFormat);
    expect(Email.validate('abc.de@fg'), EmailInvalidity.invalidFormat);
  });

  test('valid email format', () {
    expect(Email.validate(valid), null);
  });

  test('create valid instance', () {
    final emailResult = Email.create(valid);
    final Ok(value: email) = emailResult as EmailOk;
    expect(email, isA<Email>());
    expect(Email.validate(email.value), null);
  });

  test("don't create invalid instance", () {
    final emailResult = Email.create('');
    expect(emailResult, isA<EmailErr>());
  });

  test('equality by value', () {
    final Ok(value: emailOne) = Email.create(valid) as EmailOk;
    final Ok(value: emailTwo) = Email.create(valid) as EmailOk;
    expect(emailOne == emailTwo, isTrue);
  });
}
