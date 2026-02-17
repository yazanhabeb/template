import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_session_model.freezed.dart';
part 'payment_session_model.g.dart';

@freezed
abstract class PaymentSessionModel with _$PaymentSessionModel {
  const factory PaymentSessionModel({
    @JsonKey(name: "paymentId") String? paymentId,
    @JsonKey(name: "paymentUrl") String? paymentUrl,
    @JsonKey(name: "telrOrderRef") String? telrOrderRef,
    @JsonKey(name: "amount") String? amount,
    @JsonKey(name: "currency") String? currency,
  }) = _PaymentSessionModel;

  factory PaymentSessionModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentSessionModelFromJson(json);
}
