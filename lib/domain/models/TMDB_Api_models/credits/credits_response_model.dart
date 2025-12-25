import 'package:freezed_annotation/freezed_annotation.dart';
import 'credits_model.dart';
part 'credits_response_model.freezed.dart';
part 'credits_response_model.g.dart';

@freezed
class CreditsResponse with _$CreditsResponse {
  const factory CreditsResponse({
    required int id,
    required List<Credits> cast,
    required List<Credits> crew,
  }) = _CreditsResponse;

  factory CreditsResponse.fromJson(Map<String, dynamic> json) =>
      _$CreditsResponseFromJson(json);
}
