import 'package:json_annotation/json_annotation.dart';

part 'payment_method.g.dart';

@JsonSerializable()
class PaymentMethod {
  @JsonKey()
  final String id;

  @JsonKey()
  final String type;

  @JsonKey()
  final String title;

  @JsonKey()
  final String icon;

  @JsonKey()
  final String? last4;

  PaymentMethod({required this.id, required this.type, required this.title, required this.icon, this.last4});

  factory PaymentMethod.fromJson(Map<String, dynamic> json) => _$PaymentMethodFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentMethodToJson(this);
}

@JsonSerializable()
class PaymentMethodsResponse {
  @JsonKey()
  final List<PaymentMethod> data;

  PaymentMethodsResponse({required this.data});

  factory PaymentMethodsResponse.fromJson(Map<String, dynamic> json) => _$PaymentMethodsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentMethodsResponseToJson(this);
}
