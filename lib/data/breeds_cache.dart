// The saved copy of the breeds. The repository only knows this interface,
// so in tests we can swap in a simple fake (a list instead of a database).
abstract class BreedsCache {
  Stream<List<String>> watch();
  Future<void> save(List<String> names);
}
