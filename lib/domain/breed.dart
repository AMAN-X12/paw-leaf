import 'package:freezed_annotation/freezed_annotation.dart';

part 'breed.freezed.dart';
part 'breed.g.dart';

// Freezed model for the REST API data (immutable, ==, copyWith, fromJson).
@freezed
abstract class Breed with _$Breed {
  const Breed._();

  const factory Breed({
    required String breed, // "bulldog"
    String? subBreed, // "boston"
  }) = _Breed;

  factory Breed.fromJson(Map<String, dynamic> json) => _$BreedFromJson(json);

  /// "boston bulldog" or just "akita"
  String get name => subBreed == null ? breed : '$subBreed $breed';
}
