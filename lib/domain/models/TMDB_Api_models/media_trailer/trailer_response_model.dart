import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_trailer/trailer_model.dart';

part 'trailer_response_model.freezed.dart';
part 'trailer_response_model.g.dart';

// json has id, results. and results is list that has items with fields key, official,site and other fields;
//these 3 fields are the neded fields the rest no
@freezed
class TrailerResponse with _$TrailerResponse {
  const factory TrailerResponse({
    @Default(0) int id,
    @Default([]) List<TrailerModel> results,
  }) = _TrailerResponse;

  factory TrailerResponse.fromJson(Map<String, dynamic> json) =>
      _$TrailerResponseFromJson(json);
}
