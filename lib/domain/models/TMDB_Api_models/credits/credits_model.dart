import 'package:freezed_annotation/freezed_annotation.dart';
part 'credits_model.freezed.dart';
part 'credits_model.g.dart';

@freezed
class Credits with _$Credits {
  const factory Credits({
    required int id,
    required String name,
    required bool adult,
    required int gender,
    String? known_for_department,
    String? original_name,
    required double popularity,
    String? profile_path,
    int? cast_id,
    String? character,
    String? credit_id,
    int? order,
    String? department,
    String? job,
  }) = _Credits;

  factory Credits.fromJson(Map<String, dynamic> json) =>
      _$CreditsFromJson(json);
}
