import 'package:json_annotation/json_annotation.dart';

part 'payment_request.g.dart';

@JsonSerializable()
class PaymentRequest {
  @JsonKey()
  final int amount;

  @JsonKey(name: 'donation_type')
  final String donationType;

  @JsonKey(name: 'collection_id')
  final int? collectionId;

  @JsonKey(name: 'payment_method_type')
  final String paymentMethodType;

  @JsonKey(name: 'return_url')
  final String? returnUrl;

  @JsonKey()
  final String? comment;

  @JsonKey(name: 'save_payment_method')
  final bool? savePaymentMethod;

  @JsonKey()
  final bool? subscription;

  @JsonKey()
  final String? interval;

  PaymentRequest({
    required this.amount,
    required this.donationType,
    this.collectionId,
    required this.paymentMethodType,
    this.returnUrl,
    this.comment,
    this.savePaymentMethod,
    this.subscription,
    this.interval,
  });

  factory PaymentRequest.fromJson(Map<String, dynamic> json) => _$PaymentRequestFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentRequestToJson(this);
}

@JsonSerializable()
class PaymentResponse {
  @JsonKey()
  final int code;

  @JsonKey()
  final String message;

  @JsonKey(name: 'payment_id')
  final String paymentId;

  @JsonKey()
  final String status;

  @JsonKey(name: 'confirmation_required')
  final bool? confirmationRequired;

  @JsonKey(name: 'payment_url')
  final String? paymentUrl;

  @JsonKey()
  final bool? paid;

  PaymentResponse({
    required this.code,
    required this.message,
    required this.paymentId,
    required this.status,
    this.confirmationRequired,
    this.paymentUrl,
    this.paid,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json) => _$PaymentResponseFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentResponseToJson(this);
}
