import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/breed.dart';

// REST data source: the free Dog CEO API (no key needed).
class BreedsApi {
  BreedsApi([http.Client? client]) : _client = client ?? http.Client();
  final http.Client _client;

  Future<List<Breed>> fetchBreeds() async {
    final res = await _client
        .get(Uri.parse('https://dog.ceo/api/breeds/list/all'))
        .timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) {
      throw Exception('Server said ${res.statusCode}');
    }
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final message = body['message'] as Map<String, dynamic>;
    final breeds = <Breed>[];
    message.forEach((breed, subBreeds) {
      final subs = subBreeds as List;
      if (subs.isEmpty) {
        breeds.add(Breed.fromJson({'breed': breed}));
      } else {
        for (final sub in subs) {
          breeds.add(Breed.fromJson({'breed': breed, 'subBreed': sub}));
        }
      }
    });
    return breeds;
  }
}
