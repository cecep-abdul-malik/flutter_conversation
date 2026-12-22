sealed class MessageException implements Exception {
  MessageException();
}

class EmptyMessageException extends MessageException {
  EmptyMessageException();
}
