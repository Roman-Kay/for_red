// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentRequest _$PaymentRequestFromJson(Map<String, dynamic> json) =>
    PaymentRequest(
      amount: (json['amount'] as num).toInt(),
      donationType: json['donation_type'] as String,
      collectionId: (json['collection_id'] as num?)?.toInt(),
      paymentMethodType: json['payment_method_type'] as String,
      returnUrl: json['return_url'] as String?,
      comment: json['comment'] as String?,
      savePaymentMethod: json['save_payment_method'] as bool?,
      subscription: json['subscription'] as bool?,
      interval: json['interval'] as String?,
    );

Map<String, dynamic> _$PaymentRequestToJson(PaymentRequest instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'donation_type': instance.donationType,
      'collection_id': instance.collectionId,
      'payment_method_type': instance.paymentMethodType,
      'return_url': instance.returnUrl,
      'comment': instance.comment,
      'save_payment_method': instance.savePaymentMethod,
      'subscription': instance.subscription,
      'interval': instance.interval,
    };

PaymentResponse _$PaymentResponseFromJson(Map<String, dynamic> json) =>
    PaymentResponse(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      paymentId: json['payment_id'] as String,
      status: json['status'] as String,
      confirmationRequired: json['confirmation_required'] as bool?,
      paymentUrl: json['payment_url'] as String?,
      paid: json['paid'] as bool?,
    );

Map<String, dynamic> _$PaymentResponseToJson(PaymentResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'payment_id': instance.paymentId,
      'status': instance.status,
      'confirmation_required': instance.confirmationRequired,
      'payment_url': instance.paymentUrl,
      'paid': instance.paid,
    };
