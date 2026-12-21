// Like PostsException in the testing lecture: an error with a plain message.
class BreedsException implements Exception {
  BreedsException(this.message);
  final String message;

  @override
  String toString() => message;
}
