import 'dart:math';

import '../domain/chat_service.dart';
import '../domain/message.dart';

class LoremChatService implements ChatService {
  LoremChatService({
    Random? random,
    this.minDelay = const Duration(milliseconds: 30),
    this.maxDelay = const Duration(milliseconds: 60),
  }) : _random = random ?? Random();

  final Random _random;
  final Duration minDelay;
  final Duration maxDelay;

  static const _words = [
    'lorem', 'ipsum', 'dolor', 'sit', 'amet', 'consectetur', 'adipiscing',
    'elit', 'sed', 'do', 'eiusmod', 'tempor', 'incididunt', 'ut', 'labore',
    'et', 'dolore', 'magna', 'aliqua', 'enim', 'ad', 'minim', 'veniam',
    'quis', 'nostrud', 'exercitation', 'ullamco', 'laboris', 'nisi',
    'aliquip', 'ex', 'ea', 'commodo', 'consequat', 'duis', 'aute', 'irure',
    'in', 'reprehenderit', 'voluptate', 'velit', 'esse', 'cillum', 'fugiat',
    'nulla', 'pariatur', 'excepteur', 'sint', 'occaecat', 'cupidatat',
    'non', 'proident', 'sunt', 'culpa', 'qui', 'officia', 'deserunt',
    'mollit', 'anim', 'id', 'est', 'laborum',
  ];

  @override
  Stream<String> reply(List<Message> history) async* {
    final paragraphs = 1 + _random.nextInt(3); // 1-3 paragraf

    for (var p = 0; p < paragraphs; p++) {
      if (p > 0) yield '\n\n';

      final count = 25 + _random.nextInt(60); // 25-84 kata
      for (var i = 0; i < count; i++) {
        var word = _words[_random.nextInt(_words.length)];
        if (i == 0) word = word[0].toUpperCase() + word.substring(1);
        if (i == count - 1) word += '.';

        yield i == 0 ? word : ' $word';
        await _wait();
      }
    }
  }

  Future<void> _wait() {
    final range = maxDelay.inMilliseconds - minDelay.inMilliseconds;
    final ms = minDelay.inMilliseconds + (range > 0 ? _random.nextInt(range) : 0);
    return ms > 0 ? Future.delayed(Duration(milliseconds: ms)) : Future.value();
  }
}
