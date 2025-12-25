import 'package:freezed_annotation/freezed_annotation.dart';
part 'production_company_model.freezed.dart';
part 'production_company_model.g.dart';

@freezed
class ProductionCompany with _$ProductionCompany {
  const factory ProductionCompany({
    required int? id,
    String? name,
    String? logo_path,
    String? origin_country,
  }) = _ProductionCompany;

  factory ProductionCompany.fromJson(Map<String, dynamic> json) =>
      _$ProductionCompanyFromJson(json);
}
