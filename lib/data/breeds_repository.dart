import '../domain/repositories.dart';
import 'breeds_api.dart';
import 'breeds_cache.dart';

// Offline pattern (Week 12): the screen only reads the saved copy.
// refresh() copies the web data into it in the background.
// Both data sources arrive through the constructor, so tests can fake them.
class BreedsRepositoryImpl implements BreedsRepository {
  BreedsRepositoryImpl(this._api, this._cache);
  final BreedsApi _api;
  final BreedsCache _cache;

  @override
  Stream<List<String>> watchBreeds() => _cache.watch();

  @override
  Future<bool> refresh() async {
    try {
      final breeds = await _api.fetchBreeds();
      await _cache.save(breeds.map((b) => b.name).toList());
      return true;
    } catch (_) {
      return false; // no internet: the saved list stays
    }
  }
}
