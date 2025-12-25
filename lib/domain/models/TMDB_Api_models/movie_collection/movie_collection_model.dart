import 'package:freezed_annotation/freezed_annotation.dart';
part 'movie_collection_model.freezed.dart';
part 'movie_collection_model.g.dart';

@freezed
class MovieCollection with _$MovieCollection {
  const factory MovieCollection({
    required int id,
    required String name,
    String? poster_path, // ignore: non_constant_identifier_names
    String? backdrop_path, // ignore: non_constant_identifier_names
  }) = _MovieCollection;

  factory MovieCollection.fromJson(Map<String, dynamic> json) =>
      _$MovieCollectionFromJson(json);
}
