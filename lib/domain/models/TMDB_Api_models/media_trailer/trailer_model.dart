import 'package:freezed_annotation/freezed_annotation.dart';

part 'trailer_model.freezed.dart';
part 'trailer_model.g.dart';

// json has id, results. and results is list that has items with fields key, official,site and other fields;
//these 3 fields are the neded fields the rest no

@freezed
class TrailerModel with _$TrailerModel {
  const factory TrailerModel({
    @Default('') String key,
    @Default(false) bool official,
    @Default('') String site,
  }) = _TrailerModel;

  factory TrailerModel.fromJson(Map<String, dynamic> json) =>
      _$TrailerModelFromJson(json);
}
