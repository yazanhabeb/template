import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'response_model.freezed.dart';
part 'response_model.g.dart';

// تحسين: تحديد النوع ليكون Map بدلاً من dynamic
InterestsResponseModel interestsResponseModelFromJson(Map<String, dynamic> json) => 
    InterestsResponseModel.fromJson(json);

@freezed
abstract class InterestsResponseModel with _$InterestsResponseModel {
  const factory InterestsResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta, 
    @JsonKey(name: "data") List<InterestItem>? data, 
    @JsonKey(name: "errors") dynamic errors,
  }) = _InterestsResponseModel;

  factory InterestsResponseModel.fromJson(Map<String, dynamic> json) => 
      _$InterestsResponseModelFromJson(json);
}

@freezed
abstract class InterestItem with _$InterestItem implements PagingDataItem {
  const factory InterestItem({
    @JsonKey(name: "id") String? id,      
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "image") String? image,
  }) = _InterestItem;

  factory InterestItem.fromJson(Map<String, dynamic> json) => 
      _$InterestItemFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total") int? total,
     @JsonKey(name: "page") dynamic? page,
     @JsonKey(name: "size") dynamic? size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => 
      _$MetaFromJson(json);
}