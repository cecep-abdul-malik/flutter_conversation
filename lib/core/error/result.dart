sealed class Result<T, E> {
  Result();
}

final class Ok<T, E> extends Result<T, E> {
  Ok(this.value);
  final T value;
}

final class Err<T, E> extends Result<T, E> {
  Err(this.error);
  final E error;
}
